import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

/// Represents a received file transfer stored in Hive
class TransferItem extends HiveObject {
  String id;
  String fileName;
  String filePath; // Path in app documents directory
  int fileSize;
  DateTime receivedAt;
  bool isSaved; // True if user has exported to Gallery/Downloads

  TransferItem({
    required this.id,
    required this.fileName,
    required this.filePath,
    required this.fileSize,
    required this.receivedAt,
    this.isSaved = false,
  });

  /// Create a copy with updated fields
  TransferItem copyWith({
    String? id,
    String? fileName,
    String? filePath,
    int? fileSize,
    DateTime? receivedAt,
    bool? isSaved,
  }) {
    return TransferItem(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      filePath: filePath ?? this.filePath,
      fileSize: fileSize ?? this.fileSize,
      receivedAt: receivedAt ?? this.receivedAt,
      isSaved: isSaved ?? this.isSaved,
    );
  }

  /// Format file size as human-readable string
  String get formattedSize {
    if (fileSize < 1024) return '$fileSize B';
    if (fileSize < 1024 * 1024) {
      return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    }
    if (fileSize < 1024 * 1024 * 1024) {
      return '${(fileSize / 1024 / 1024).toStringAsFixed(1)} MB';
    }
    return '${(fileSize / 1024 / 1024 / 1024).toStringAsFixed(2)} GB';
  }

  /// Format timestamp with intl package
  String get formattedDateTime {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final receivedDate = DateTime(receivedAt.year, receivedAt.month, receivedAt.day);

    if (receivedDate == today) {
      return 'Today, ${DateFormat.Hm().format(receivedAt)}';
    } else if (receivedDate == today.subtract(const Duration(days: 1))) {
      return 'Yesterday, ${DateFormat.Hm().format(receivedAt)}';
    } else {
      return DateFormat('MMM d, HH:mm').format(receivedAt);
    }
  }

  @override
  String toString() {
    return 'TransferItem(id: $id, fileName: $fileName, fileSize: $formattedSize)';
  }
}

/// Manual Hive Adapter for TransferItem
class TransferItemAdapter extends TypeAdapter<TransferItem> {
  @override
  final int typeId = 0;

  @override
  TransferItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };

    return TransferItem(
      id: fields[0] as String,
      fileName: fields[1] as String,
      filePath: fields[2] as String,
      fileSize: fields[3] as int,
      receivedAt: fields[4] as DateTime,
      isSaved: fields[5] as bool? ?? false,
    );
  }

  @override
  void write(BinaryWriter writer, TransferItem obj) {
    writer
      ..writeByte(6) // Number of fields
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.fileName)
      ..writeByte(2)
      ..write(obj.filePath)
      ..writeByte(3)
      ..write(obj.fileSize)
      ..writeByte(4)
      ..write(obj.receivedAt)
      ..writeByte(5)
      ..write(obj.isSaved);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransferItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
