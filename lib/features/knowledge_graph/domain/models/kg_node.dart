import 'package:freezed_annotation/freezed_annotation.dart';

part 'kg_node.freezed.dart';
part 'kg_node.g.dart';

@freezed
class KgNode with _$KgNode {
  const factory KgNode({
    required String id,
    
    /// Node Type identifier: e.g., 'Radical', 'Kanji', 'Vocab', 'Grammar'
    required String label,
    
    /// Display name / Primary representation
    required String name,
    
    /// Flexible JSON properties mapped as Dart Maps, allowing varying data structures
    /// depending on if it is a Radical (visual data) vs a Grammar point (ruleset)
    required Map<String, dynamic> properties,
  }) = _KgNode;

  factory KgNode.fromJson(Map<String, dynamic> json) => _$KgNodeFromJson(json);
}
