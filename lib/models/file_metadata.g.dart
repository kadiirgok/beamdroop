// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FileMetadataImpl _$$FileMetadataImplFromJson(Map<String, dynamic> json) =>
    _$FileMetadataImpl(
      fileName: json['fileName'] as String,
      fileSize: (json['fileSize'] as num).toInt(),
      fileType: json['fileType'] as String,
      transferId: json['transferId'] as String,
      fileHash: json['fileHash'] as String,
      totalChunks: (json['totalChunks'] as num).toInt(),
    );

Map<String, dynamic> _$$FileMetadataImplToJson(_$FileMetadataImpl instance) =>
    <String, dynamic>{
      'fileName': instance.fileName,
      'fileSize': instance.fileSize,
      'fileType': instance.fileType,
      'transferId': instance.transferId,
      'fileHash': instance.fileHash,
      'totalChunks': instance.totalChunks,
    };

_$FileHeaderMessageImpl _$$FileHeaderMessageImplFromJson(
        Map<String, dynamic> json) =>
    _$FileHeaderMessageImpl(
      type: $enumDecode(_$MessageTypeEnumMap, json['type']),
      metadata: FileMetadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$FileHeaderMessageImplToJson(
        _$FileHeaderMessageImpl instance) =>
    <String, dynamic>{
      'type': _$MessageTypeEnumMap[instance.type]!,
      'metadata': instance.metadata,
    };

const _$MessageTypeEnumMap = {
  MessageType.fileHeader: 'fileHeader',
  MessageType.fileChunk: 'fileChunk',
  MessageType.chunkAck: 'chunkAck',
  MessageType.transferComplete: 'transferComplete',
  MessageType.transferError: 'transferError',
  MessageType.hashVerification: 'hashVerification',
};

_$FileChunkMessageImpl _$$FileChunkMessageImplFromJson(
        Map<String, dynamic> json) =>
    _$FileChunkMessageImpl(
      type: $enumDecode(_$MessageTypeEnumMap, json['type']),
      transferId: json['transferId'] as String,
      chunkIndex: (json['chunkIndex'] as num).toInt(),
      totalChunks: (json['totalChunks'] as num).toInt(),
      data: json['data'] as String,
    );

Map<String, dynamic> _$$FileChunkMessageImplToJson(
        _$FileChunkMessageImpl instance) =>
    <String, dynamic>{
      'type': _$MessageTypeEnumMap[instance.type]!,
      'transferId': instance.transferId,
      'chunkIndex': instance.chunkIndex,
      'totalChunks': instance.totalChunks,
      'data': instance.data,
    };

_$TransferCompleteMessageImpl _$$TransferCompleteMessageImplFromJson(
        Map<String, dynamic> json) =>
    _$TransferCompleteMessageImpl(
      type: $enumDecode(_$MessageTypeEnumMap, json['type']),
      transferId: json['transferId'] as String,
      success: json['success'] as bool,
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$$TransferCompleteMessageImplToJson(
        _$TransferCompleteMessageImpl instance) =>
    <String, dynamic>{
      'type': _$MessageTypeEnumMap[instance.type]!,
      'transferId': instance.transferId,
      'success': instance.success,
      'errorMessage': instance.errorMessage,
    };

_$ProtocolMessageImpl _$$ProtocolMessageImplFromJson(
        Map<String, dynamic> json) =>
    _$ProtocolMessageImpl(
      type: $enumDecode(_$MessageTypeEnumMap, json['type']),
      payload: json['payload'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$$ProtocolMessageImplToJson(
        _$ProtocolMessageImpl instance) =>
    <String, dynamic>{
      'type': _$MessageTypeEnumMap[instance.type]!,
      'payload': instance.payload,
    };
