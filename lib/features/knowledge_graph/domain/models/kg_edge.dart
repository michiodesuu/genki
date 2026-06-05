import 'package:freezed_annotation/freezed_annotation.dart';

part 'kg_edge.freezed.dart';
part 'kg_edge.g.dart';

@freezed
class KgEdge with _$KgEdge {
  const factory KgEdge({
    required String id,
    required String sourceId,
    required String targetId,
    
    /// Defines the Subject-Predicate-Oblique relation types or phonetics.
    /// Examples: 'HAS_RADICAL', 'PHONETIC_OF', 'USED_IN_VOCAB'
    required String relationType,
    
    @Default(1.0) double confidence,
    
    /// Additional edge context, such as the specific particle connecting the syntax
    Map<String, dynamic>? metadata,
  }) = _KgEdge;

  factory KgEdge.fromJson(Map<String, dynamic> json) => _$KgEdgeFromJson(json);
}
