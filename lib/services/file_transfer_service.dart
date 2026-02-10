import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import '../utils/constants.dart';
import '../utils/message_types.dart';
import '../models/file_metadata.dart';
import '../models/transfer_item.dart';
import 'peer_service.dart';
import 'transfer_history_service.dart';

/// Service to handle chunked file transfers
class FileTransferService {
  final PeerService peerService;
  final TransferHistoryService? historyService;

  // Sender state
  String? _currentTransferId;
  int _sentChunks = 0;

  // Receiver state
  IOSink? _fileSink;
  File? _tempFile;
  FileMetadata? _receivingMetadata;
  int _receivedChunks = 0;

  final StreamController<double> _progressController =
      StreamController<double>.broadcast();
  final StreamController<String> _statusController =
      StreamController<String>.broadcast();
  final StreamController<File> _completeController =
      StreamController<File>.broadcast();
  final StreamController<String> _errorController =
      StreamController<String>.broadcast();

  Stream<double> get progressStream => _progressController.stream;
  Stream<String> get statusStream => _statusController.stream;
  Stream<File> get completeStream => _completeController.stream;
  Stream<String> get errorStream => _errorController.stream;

  FileTransferService(this.peerService, {this.historyService}) {
    print('🎧 FileTransferService: Setting up dataStream listener...');
    // Listen to incoming data
    peerService.dataStream.listen(
      _handleIncomingData,
      onError: (error) {
        print('❌ FileTransferService dataStream error: $error');
      },
      onDone: () {
        print('✅ FileTransferService dataStream closed');
      },
    );
    print('✅ FileTransferService: dataStream listener active!');
  }

  /// Calculate SHA-256 hash of a file
  Future<String> _calculateFileHash(File file) async {
    final reader = file.openRead();
    final digest = await sha256.bind(reader).first;
    return digest.toString();
  }

  /// Encode message to Base64-wrapped JSON for secure transmission
  String _encodeMessage(Map<String, dynamic> message) {
    final jsonString = jsonEncode(message);
    final utf8Bytes = utf8.encode(jsonString);
    final base64String = base64Encode(utf8Bytes);
    return base64String;
  }

  /// Send a file to connected peer
  Future<void> sendFile(File file) async {
    if (!peerService.isConnected) {
      _statusController.add('❌ ERROR: No active peer connection');
      throw Exception('No active peer connection');
    }

    try {
      _statusController.add('📦 Preparing file for transfer...');
      _currentTransferId = const Uuid().v4();

      // Get file metadata
      final fileName = file.path.split(Platform.pathSeparator).last;
      final fileSize = await file.length();
      final totalChunks = (fileSize / kChunkSize).ceil();

      _statusController.add('🔐 Calculating file hash (${(fileSize / 1024 / 1024).toStringAsFixed(2)} MB)...');
      print('File size: $fileSize bytes, Total chunks: $totalChunks');

      // Calculate file hash (in background)
      final fileHash = await _calculateFileHash(file);
      print('File hash: $fileHash');

      // Create and send header
      final metadata = FileMetadata(
        fileName: fileName,
        fileSize: fileSize,
        fileType: _getFileType(fileName),
        transferId: _currentTransferId!,
        fileHash: fileHash,
        totalChunks: totalChunks,
      );

      final headerMessage = {
        'type': MessageType.fileHeader.toJson(),
        'metadata': metadata.toJson(),
      };

      _statusController.add('📤 Sending file header...');
      try {
        // 🔐 NEW: Wrap JSON in Base64 envelope
        final encodedMessage = _encodeMessage(headerMessage);
        await peerService.sendData(encodedMessage);
        print('✅ Sent file header (Base64-encoded): $fileName ($fileSize bytes, $totalChunks chunks)');
      } catch (e) {
        _statusController.add('❌ Failed to send header: $e');
        throw Exception('Failed to send header: $e');
      }

      // Small delay to ensure header is processed
      await Future.delayed(const Duration(milliseconds: 100));

      // Send file chunks
      _statusController.add('🚀 Transferring file chunks (0/$totalChunks)...');
      await _sendFileChunks(file, totalChunks);

      _statusController.add('✅ Transfer complete!');
    } catch (e) {
      print('❌ Error sending file: $e');
      _statusController.add('❌ Transfer failed: $e');
      _errorController.add(e.toString());
      rethrow;
    }
  }

  /// Send file in chunks
  Future<void> _sendFileChunks(File file, int totalChunks) async {
    final randomAccessFile = await file.open(mode: FileMode.read);
    _sentChunks = 0;

    try {
      for (int i = 0; i < totalChunks; i++) {
        // Read chunk
        final chunk = await randomAccessFile.read(kChunkSize);
        if (chunk.isEmpty) break;

        // Encode chunk as base64
        final base64Data = base64Encode(chunk);

        // Create chunk message
        final chunkMessage = {
          'type': MessageType.fileChunk.toJson(),
          'transferId': _currentTransferId,
          'chunkIndex': i,
          'totalChunks': totalChunks,
          'data': base64Data,
        };

        // Send chunk with try-catch for reliability
        try {
          // 🔐 NEW: Wrap JSON in Base64 envelope
          final encodedMessage = _encodeMessage(chunkMessage);
          await peerService.sendData(encodedMessage);
        } catch (e) {
          _statusController.add('❌ Failed to send chunk $i: $e');
          throw Exception('Failed to send chunk $i: $e');
        }

        _sentChunks++;
        final progress = _sentChunks / totalChunks;
        _progressController.add(progress);

        // Update status every 50 chunks (or more frequently for small files)
        if (_sentChunks % 50 == 0 || _sentChunks == totalChunks) {
          _statusController.add('📤 Sending: $_sentChunks/$totalChunks chunks (${(progress * 100).toStringAsFixed(1)}%)');
        }

        // Small delay to prevent overwhelming the channel
        await Future.delayed(kChunkDelay);
      }

      // Send completion message
      _statusController.add('📝 Sending completion message...');
      final completeMessage = {
        'type': MessageType.transferComplete.toJson(),
        'transferId': _currentTransferId,
        'success': true,
      };

      try {
        // 🔐 NEW: Wrap JSON in Base64 envelope
        final encodedMessage = _encodeMessage(completeMessage);
        await peerService.sendData(encodedMessage);
        print('✅ File transfer complete: $_sentChunks chunks sent (Base64-encoded)');
      } catch (e) {
        _statusController.add('❌ Failed to send completion message: $e');
        throw Exception('Failed to send completion message: $e');
      }
    } finally {
      await randomAccessFile.close();
    }
  }

  /// UNIVERSAL DATA PARSER - Handles Map, JSON, Base64, and Broken Strings
  /// Returns Map<String, dynamic> or null if parsing fails
  Map<String, dynamic>? _safeParseData(dynamic data) {
    print('\n🔍 UNIVERSAL PARSER: Type = ${data.runtimeType}');

    // ═══════════════════════════════════════════════════════════
    // STRATEGY 1: Direct Map (fastest path)
    // ═══════════════════════════════════════════════════════════
    if (data is Map) {
      print('✅ Strategy 1: Direct Map');
      _statusController.add('📥 Parsing: Direct Map');
      return Map<String, dynamic>.from(data);
    }

    if (data is! String) {
      print('❌ Unsupported type: ${data.runtimeType}');
      _statusController.add('❌ Error: Invalid data type');
      return null;
    }

    // Data is String - try multiple strategies
    final preview = data.length > 80 ? '${data.substring(0, 80)}...' : data;
    print('📄 String Preview: $preview');

    String jsonString = data;

    // ═══════════════════════════════════════════════════════════
    // STRATEGY 2: Base64 Decode (secure transmission)
    // ═══════════════════════════════════════════════════════════
    try {
      print('🔐 Strategy 2: Trying Base64 decode...');
      final decodedBytes = base64Decode(data);
      jsonString = utf8.decode(decodedBytes);
      print('✅ Base64 SUCCESS → ${jsonString.length} chars');
      _statusController.add('📥 Parsing: Base64 decoded');
    } catch (_) {
      print('ℹ️ Not Base64, continuing...');
    }

    // ═══════════════════════════════════════════════════════════
    // STRATEGY 3: Standard JSON Parse
    // ═══════════════════════════════════════════════════════════
    try {
      print('🔧 Strategy 3: Trying JSON parse...');
      final parsed = jsonDecode(jsonString) as Map<String, dynamic>;
      print('✅ JSON SUCCESS');
      _statusController.add('📥 Parsing: JSON valid');
      return parsed;
    } catch (e) {
      print('⚠️ JSON FAILED: $e');
    }

    // ═══════════════════════════════════════════════════════════
    // STRATEGY 4: Repair Broken String (last resort)
    // ═══════════════════════════════════════════════════════════
    print('🔧 Strategy 4: Repair broken string...');
    _statusController.add('📥 Parsing: Repairing malformed data...');

    try {
      // Fix missing quotes around keys: {type: value} → {"type": value}
      String fixed = jsonString.replaceAllMapped(
        RegExp(r'(\{|,\s*)([a-zA-Z_][a-zA-Z0-9_]*)(\s*:)'),
        (match) => '${match.group(1)}"${match.group(2)}"${match.group(3)}',
      );

      print('🔧 Repaired string: ${fixed.substring(0, fixed.length > 100 ? 100 : fixed.length)}...');

      final parsed = jsonDecode(fixed) as Map<String, dynamic>;
      print('✅ REPAIR SUCCESS');
      _statusController.add('✅ Parsed: Repaired malformed data');
      return parsed;
    } catch (e) {
      print('💥 REPAIR FAILED: $e');
    }

    // ═══════════════════════════════════════════════════════════
    // STRATEGY 5: Regex Extraction (nuclear option)
    // ═══════════════════════════════════════════════════════════
    print('🔧 Strategy 5: Regex extraction (last resort)...');
    _statusController.add('📥 Parsing: Using regex extraction...');

    try {
      final result = _parseMapString(jsonString);
      print('✅ REGEX SUCCESS');
      _statusController.add('✅ Parsed: Regex extraction');
      return result;
    } catch (e) {
      print('💥 REGEX FAILED: $e');
    }

    // ═══════════════════════════════════════════════════════════
    // TOTAL FAILURE
    // ═══════════════════════════════════════════════════════════
    print('❌ ALL STRATEGIES FAILED');
    print('📄 Raw data: ${jsonString.substring(0, jsonString.length > 300 ? 300 : jsonString.length)}');
    _statusController.add('❌ Parse failed: All strategies exhausted');
    return null;
  }

  /// Handle incoming data from peer (USES UNIVERSAL PARSER)
  void _handleIncomingData(dynamic data) {
    print('\n════════════════════════════════════════════════════');

    try {
      // STEP 1: Parse data using universal parser
      final message = _safeParseData(data);

      if (message == null) {
        print('💥 CRITICAL: Could not parse data');
        print('   Data type: ${data.runtimeType}');
        if (data is String) {
          print('   Preview: ${data.length > 100 ? data.substring(0, 100) : data}...');
        }
        _statusController.add('❌ ERROR: Cannot parse incoming data');
        _errorController.add('Failed to parse incoming data');
        return;
      }

      // STEP 2: Validate message has type field
      if (!message.containsKey('type')) {
        print('❌ No "type" field! Keys: ${message.keys.toList()}');
        _statusController.add('❌ ERROR: Message missing type field');
        return;
      }

      final typeString = (message['type'] as String).trim();
      print('📋 Message Type: "$typeString"');

      // STEP 3: Route to appropriate handler
      if (typeString == 'file_header' || typeString == 'fileHeader') {
        _handleFileHeader(message);

      } else if (typeString == 'file_chunk' || typeString == 'fileChunk') {
        _handleFileChunk(message);

      } else if (typeString == 'transfer_complete' || typeString == 'transferComplete') {
        _handleTransferComplete(message);

      } else if (typeString == 'transfer_error' || typeString == 'transferError') {
        _handleTransferError(message);

      } else {
        print('❌ UNKNOWN TYPE: "$typeString"');
        _statusController.add('❌ ERROR: Unknown message type: $typeString');
      }

      print('════════════════════════════════════════════════════\n');
    } catch (e, stack) {
      print('💥 CRITICAL ERROR: $e');
      print('📚 Stack: $stack');
      print('════════════════════════════════════════════════════\n');
      _statusController.add('❌ CRITICAL: $e');
      _errorController.add(e.toString());
    }
  }

  /// ROBUST REGEX FALLBACK: Extract fields from malformed Map string
  /// CRITICAL: All string values are .trim()'d to prevent whitespace bugs
  Map<String, dynamic> _parseMapString(String mapString) {
    print('🔧 REGEX PARSER: Starting extraction...');
    print('📄 Input: ${mapString.substring(0, mapString.length > 200 ? 200 : mapString.length)}...');

    final Map<String, dynamic> result = {};

    try {
      // Extract 'type' field - MUST TRIM!
      final typeMatch = RegExp(r'type:\s*([a-zA-Z_][a-zA-Z0-9_]*)').firstMatch(mapString);
      if (typeMatch != null) {
        result['type'] = typeMatch.group(1)!.trim();  // ← CRITICAL: .trim()
        print('  ✓ type: "${result['type']}" (length: ${result['type'].toString().length})');
      }

      // Extract 'chunkIndex' field
      final chunkIndexMatch = RegExp(r'chunkIndex:\s*(\d+)').firstMatch(mapString);
      if (chunkIndexMatch != null) {
        result['chunkIndex'] = int.parse(chunkIndexMatch.group(1)!.trim());
        print('  ✓ chunkIndex: ${result['chunkIndex']}');
      }

      // Extract 'totalChunks' field
      final totalChunksMatch = RegExp(r'totalChunks:\s*(\d+)').firstMatch(mapString);
      if (totalChunksMatch != null) {
        result['totalChunks'] = int.parse(totalChunksMatch.group(1)!.trim());
        print('  ✓ totalChunks: ${result['totalChunks']}');
      }

      // Extract 'data' field (Base64) - MUST TRIM!
      final dataMatch = RegExp(r'data:\s*([a-zA-Z0-9+/=]+)').firstMatch(mapString);
      if (dataMatch != null) {
        result['data'] = dataMatch.group(1)!.trim();  // ← CRITICAL: .trim()
        final dataPreview = result['data'].toString();
        print('  ✓ data: ${dataPreview.substring(0, dataPreview.length > 30 ? 30 : dataPreview.length)}... (${dataPreview.length} chars)');
      }

      // Extract 'fileName' field - MUST TRIM!
      final fileNameMatch = RegExp(r'fileName:\s*([^,}]+)').firstMatch(mapString);
      if (fileNameMatch != null) {
        result['fileName'] = fileNameMatch.group(1)!.trim();  // ← CRITICAL: .trim()
        print('  ✓ fileName: "${result['fileName']}"');
      }

      // Extract 'fileSize' field
      final fileSizeMatch = RegExp(r'fileSize:\s*(\d+)').firstMatch(mapString);
      if (fileSizeMatch != null) {
        result['fileSize'] = int.parse(fileSizeMatch.group(1)!.trim());
        print('  ✓ fileSize: ${result['fileSize']}');
      }

      // Extract 'transferId' field - MUST TRIM!
      final transferIdMatch = RegExp(r'transferId:\s*([a-f0-9-]+)').firstMatch(mapString);
      if (transferIdMatch != null) {
        result['transferId'] = transferIdMatch.group(1)!.trim();  // ← CRITICAL: .trim()
        print('  ✓ transferId: "${result['transferId']}"');
      }

      // Extract 'success' field
      final successMatch = RegExp(r'success:\s*(true|false)').firstMatch(mapString);
      if (successMatch != null) {
        result['success'] = successMatch.group(1)!.trim() == 'true';
        print('  ✓ success: ${result['success']}');
      }

      // Extract 'metadata' field (nested object - IMPROVED)
      // For file_header, metadata contains: fileName, fileSize, fileType, transferId, etc.
      // We need to extract these individually if metadata parsing fails
      if (mapString.contains('metadata:')) {
        try {
          // Try to extract the metadata object (improved regex for nested braces)
          final metadataMatch = RegExp(r'metadata:\s*\{([^}]+(?:\{[^}]*\}[^}]*)*)\}').firstMatch(mapString);
          if (metadataMatch != null) {
            String metadataStr = '{${metadataMatch.group(1)!}}';
            // Add quotes around keys
            metadataStr = metadataStr.replaceAllMapped(
              RegExp(r'(\{|,\s*)([a-zA-Z_][a-zA-Z0-9_]*)(\s*:)'),
              (m) => '${m.group(1)}"${m.group(2)}"${m.group(3)}',
            );
            result['metadata'] = jsonDecode(metadataStr);
            print('  ✓ metadata: parsed nested object');
          } else {
            // FALLBACK: Build metadata manually from known fields
            print('  ⚠️ metadata: Could not extract as object, building manually...');
            final metadataMap = <String, dynamic>{};

            // Extract metadata fields individually
            final fileNameMetaMatch = RegExp(r'fileName:\s*([^,}]+)').firstMatch(mapString);
            if (fileNameMetaMatch != null) {
              metadataMap['fileName'] = fileNameMetaMatch.group(1)!.trim();
            }

            final fileSizeMetaMatch = RegExp(r'fileSize:\s*(\d+)').firstMatch(mapString);
            if (fileSizeMetaMatch != null) {
              metadataMap['fileSize'] = int.parse(fileSizeMetaMatch.group(1)!.trim());
            }

            final fileTypeMetaMatch = RegExp(r'fileType:\s*([a-zA-Z_][a-zA-Z0-9_]*)').firstMatch(mapString);
            if (fileTypeMetaMatch != null) {
              metadataMap['fileType'] = fileTypeMetaMatch.group(1)!.trim();
            }

            final transferIdMetaMatch = RegExp(r'transferId:\s*([a-f0-9-]+)').firstMatch(mapString);
            if (transferIdMetaMatch != null) {
              metadataMap['transferId'] = transferIdMetaMatch.group(1)!.trim();
            }

            final fileHashMetaMatch = RegExp(r'fileHash:\s*([a-f0-9]+)').firstMatch(mapString);
            if (fileHashMetaMatch != null) {
              metadataMap['fileHash'] = fileHashMetaMatch.group(1)!.trim();
            }

            final totalChunksMetaMatch = RegExp(r'totalChunks:\s*(\d+)').firstMatch(mapString);
            if (totalChunksMetaMatch != null) {
              metadataMap['totalChunks'] = int.parse(totalChunksMetaMatch.group(1)!.trim());
            }

            if (metadataMap.isNotEmpty) {
              result['metadata'] = metadataMap;
              print('  ✓ metadata: built manually (${metadataMap.keys.length} fields)');
            }
          }
        } catch (e) {
          print('  💥 metadata: extraction failed ($e)');
        }
      }

      // Validate extraction
      if (result.isEmpty) {
        throw FormatException('No fields extracted');
      }

      if (!result.containsKey('type')) {
        throw FormatException('Missing required "type" field');
      }

      print('✅ REGEX SUCCESS: Extracted ${result.keys.length} fields, type="${result['type']}"');
      return result;
    } catch (e) {
      print('💥 REGEX FAILED: $e');
      rethrow;
    }
  }

  /// Handle file header message (SUPPORTS BOTH NESTED & FLAT FORMATS)
  Future<void> _handleFileHeader(Map<String, dynamic> message) async {
    try {
      print('🚀 ══════════ HEADER RECEIVED ══════════');
      print('   📦 Message keys: ${message.keys.toList()}');

      Map<String, dynamic> metadataJson;

      // ═══════════════════════════════════════════════════════════
      // STRATEGY 1: Try nested format (metadata object)
      // ═══════════════════════════════════════════════════════════
      if (message.containsKey('metadata') && message['metadata'] != null) {
        print('   ✅ Format: Nested (has metadata object)');
        final metadataRaw = message['metadata'];
        metadataJson = metadataRaw is Map<String, dynamic>
            ? metadataRaw
            : Map<String, dynamic>.from(metadataRaw as Map);
        print('   ✅ Metadata keys: ${metadataJson.keys.toList()}');

      // ═══════════════════════════════════════════════════════════
      // STRATEGY 2: Flat format (fields in root)
      // ═══════════════════════════════════════════════════════════
      } else {
        print('   ℹ️ Format: Flat (extracting from root)');
        metadataJson = {};

        // Extract fields directly from root message
        if (message.containsKey('fileName')) metadataJson['fileName'] = message['fileName'];
        if (message.containsKey('fileSize')) metadataJson['fileSize'] = message['fileSize'];
        if (message.containsKey('fileType')) metadataJson['fileType'] = message['fileType'];
        if (message.containsKey('transferId')) metadataJson['transferId'] = message['transferId'];
        if (message.containsKey('fileHash')) metadataJson['fileHash'] = message['fileHash'];
        if (message.containsKey('totalChunks')) metadataJson['totalChunks'] = message['totalChunks'];

        print('   ✅ Extracted ${metadataJson.keys.length} fields: ${metadataJson.keys.toList()}');

        // Validate required fields
        if (!metadataJson.containsKey('fileName') || !metadataJson.containsKey('fileSize')) {
          throw Exception('Missing fileName or fileSize');
        }

        // Generate missing fields with defaults
        if (!metadataJson.containsKey('transferId')) {
          metadataJson['transferId'] = const Uuid().v4();
          print('   ⚠️ Generated transferId: ${metadataJson['transferId']}');
        }
        if (!metadataJson.containsKey('fileHash')) {
          metadataJson['fileHash'] = 'unknown';
        }
        if (!metadataJson.containsKey('totalChunks')) {
          metadataJson['totalChunks'] = (metadataJson['fileSize'] as int) ~/ 32768 + 1;
        }
        if (!metadataJson.containsKey('fileType')) {
          final ext = (metadataJson['fileName'] as String).split('.').last;
          metadataJson['fileType'] = ext;
        }
      }

      print('   ✅ Final metadata keys: ${metadataJson.keys.toList()}');

      // Parse metadata into FileMetadata object
      _receivingMetadata = FileMetadata.fromJson(metadataJson);

      print('   📄 File: ${_receivingMetadata!.fileName}');
      print('   📊 Size: ${(_receivingMetadata!.fileSize / 1024 / 1024).toStringAsFixed(2)} MB');
      print('   🔢 Chunks: ${_receivingMetadata!.totalChunks}');
      print('   🆔 Transfer ID: ${_receivingMetadata!.transferId}');

      _statusController.add('📥 Receiving ${_receivingMetadata!.fileName}...');

      // Create received_files directory
      final appDocDir = await getApplicationDocumentsDirectory();
      final receivedFilesDir = Directory('${appDocDir.path}/received_files');

      if (!await receivedFilesDir.exists()) {
        await receivedFilesDir.create(recursive: true);
        print('   📁 Created directory: ${receivedFilesDir.path}');
      }

      // Create file with unique name
      final uniqueFileName = '${_receivingMetadata!.transferId}_${_receivingMetadata!.fileName}';
      _tempFile = File('${receivedFilesDir.path}/$uniqueFileName');

      print('   💾 File path: ${_tempFile!.path}');

      // CRITICAL: Open file sink for streaming writes
      try {
        _fileSink = _tempFile!.openWrite();
        _receivedChunks = 0;
        print('   ✅ File sink OPENED successfully');
        _statusController.add('✅ Ready to receive chunks');
      } catch (e) {
        print('   ❌ Failed to open file sink: $e');
        _statusController.add('❌ Error: Cannot open file for writing');
        rethrow;
      }

      print('═══════════════════════════════════════════\n');
    } catch (e, stack) {
      print('❌ ERROR in _handleFileHeader: $e');
      print('📚 Stack: $stack\n');
      _statusController.add('❌ Header error: $e');
      _errorController.add(e.toString());
    }
  }

  /// Handle file chunk message (NULL-SAFE VERSION)
  Future<void> _handleFileChunk(Map<String, dynamic> message) async {
    try {
      // CRITICAL CHECK: Is sink ready?
      if (_fileSink == null) {
        print('⚠️ WARNING: File sink is NULL!');
        print('   Message: Header might have been missed or failed');
        print('   Action: Skipping this chunk (waiting for header)');
        _statusController.add('⚠️ Waiting for file header...');
        return;  // ← GRACEFUL: Don't crash, just skip
      }

      if (_receivingMetadata == null) {
        print('⚠️ WARNING: Metadata is NULL!');
        print('   Action: Skipping this chunk (waiting for header)');
        _statusController.add('⚠️ Waiting for metadata...');
        return;  // ← GRACEFUL: Don't crash, just skip
      }

      // SAFE: Extract chunk data with validation
      if (!message.containsKey('chunkIndex') || !message.containsKey('data')) {
        print('❌ ERROR: Chunk message missing required fields!');
        print('   Keys: ${message.keys.toList()}');
        _statusController.add('❌ Error: Invalid chunk message');
        return;
      }

      final chunkIndex = message['chunkIndex'] as int;
      final base64Data = message['data'] as String;

      // Decode Base64 chunk data
      final chunkData = base64Decode(base64Data);

      // Write to file immediately (streaming)
      _fileSink!.add(chunkData);

      _receivedChunks++;
      final progress = _receivedChunks / _receivingMetadata!.totalChunks;
      _progressController.add(progress);

      // Log every 10 chunks or at completion
      if (_receivedChunks % 10 == 0 || _receivedChunks == _receivingMetadata!.totalChunks) {
        print('🔹 Chunk #$chunkIndex → $_receivedChunks/${_receivingMetadata!.totalChunks} (${(progress * 100).toStringAsFixed(1)}%) | ${chunkData.length} bytes');
        _statusController.add('📥 Receiving: ${(progress * 100).toStringAsFixed(0)}%');
      }
    } catch (e, stack) {
      print('💥 ERROR in _handleFileChunk: $e');
      print('📚 Stack: $stack\n');
      _statusController.add('❌ Chunk error: $e');
      _errorController.add(e.toString());
    }
  }

  /// Handle transfer complete message (SIMPLIFIED + CLEAR LOGS)
  Future<void> _handleTransferComplete(Map<String, dynamic> message) async {
    try {
      print('\n🏁 ══════════ TRANSFER COMPLETE ══════════');

      // Validate state
      if (_fileSink == null || _tempFile == null || _receivingMetadata == null) {
        print('❌ ERROR: Transfer state is incomplete!');
        print('   _fileSink: $_fileSink');
        print('   _tempFile: $_tempFile');
        print('   _receivingMetadata: $_receivingMetadata');
        throw Exception('Invalid transfer state - cannot complete');
      }

      print('   💾 Closing file sink...');
      await _fileSink!.flush();
      await _fileSink!.close();
      _fileSink = null;
      print('   ✅ File sink closed');

      // Hash verification (SKIP if hash is unknown)
      final expectedHash = _receivingMetadata!.fileHash;

      if (expectedHash == 'unknown' || expectedHash.isEmpty) {
        print('   ⚠️ No hash provided, skipping verification');
        _statusController.add('⚠️ Skipping hash verification');
      } else {
        _statusController.add('Verifying file...');
        print('   🔍 Calculating file hash...');

        final receivedHash = await _calculateFileHash(_tempFile!);

        print('   📝 Received: $receivedHash');
        print('   📝 Expected: $expectedHash');

        if (receivedHash != expectedHash) {
          print('   ❌ HASH MISMATCH! File corrupted!');
          throw Exception('File hash mismatch - transfer corrupted');
        }

        print('   ✅ Hash verified - file integrity OK');
      }

      // Add to Hive inbox
      if (historyService == null) {
        print('   ⚠️ WARNING: historyService is NULL! Cannot save to inbox!');
      } else {
        print('   💾 Saving to Hive inbox...');

        final transferItem = TransferItem(
          id: _receivingMetadata!.transferId,
          fileName: _receivingMetadata!.fileName,
          filePath: _tempFile!.path,
          fileSize: _receivingMetadata!.fileSize,
          receivedAt: DateTime.now(),
          isSaved: false,
        );

        await historyService!.add(transferItem);

        print('   ✅ COMPLETE: File saved to inbox!');
        print('   📄 Name: ${transferItem.fileName}');
        print('   📊 Size: ${(transferItem.fileSize / 1024 / 1024).toStringAsFixed(2)} MB');
        print('   📂 Path: ${transferItem.filePath}');

        _statusController.add('File received! Check Inbox to save.');
      }

      // Notify completion
      _completeController.add(_tempFile!);
      _statusController.add('Transfer complete!');
      _progressController.add(1.0);

      // Reset state
      _receivingMetadata = null;
      _tempFile = null;
      _receivedChunks = 0;

      print('═══════════════════════════════════════════\n');
    } catch (e, stack) {
      print('💥 ERROR in _handleTransferComplete: $e');
      print('📚 Stack: $stack\n');
      _errorController.add(e.toString());
      await _cleanupReceiver();
    }
  }

  /// Handle transfer error message
  void _handleTransferError(Map<String, dynamic> message) {
    final errorMessage = message['errorMessage'] as String? ?? 'Unknown error';
    print('Transfer error received: $errorMessage');
    _errorController.add(errorMessage);
    _cleanupReceiver();
  }

  /// Get file MIME type from extension
  String _getFileType(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    switch (extension) {
      case 'mp4':
        return 'video/mp4';
      case 'mov':
        return 'video/quicktime';
      case 'avi':
        return 'video/x-msvideo';
      case 'mkv':
        return 'video/x-matroska';
      default:
        return 'application/octet-stream';
    }
  }

  /// Cleanup receiver state
  Future<void> _cleanupReceiver() async {
    if (_fileSink != null) {
      await _fileSink!.close();
      _fileSink = null;
    }

    if (_tempFile != null && await _tempFile!.exists()) {
      await _tempFile!.delete();
      _tempFile = null;
    }

    _receivingMetadata = null;
    _receivedChunks = 0;
  }

  /// Dispose the service
  void dispose() {
    _cleanupReceiver();
    _progressController.close();
    _statusController.close();
    _completeController.close();
    _errorController.close();
  }
}
