import 'package:drift/drift.dart';

// TBox: กำหนดประเภทของ Node
enum KGNodeLabel { radical, kanji, vocab, grammar, concept }

// RBox: กำหนดประเภทของความสัมพันธ์
enum KGRelationType { 
  hasRadical,     // คันจิประกอบด้วย Radical นี้
  phoneticOf,     // คันจิใช้ชิ้นส่วนนี้ในการออกเสียง (Phonetic Component)
  usedInVocab,    // คันจินี้ถูกใช้ในคำศัพท์นี้
  spoblDependency // ความสัมพันธ์ทางไวยากรณ์แบบ Subject-Predicate-Oblique
}

// ABox (Nodes): ตารางเก็บ Instance ของข้อมูล
@DataClassName('KGNode')
class KGNodes extends Table {
  TextColumn get id => text()(); // UUID หรือ รหัสอ้างอิง
  IntColumn get label => intEnum<KGNodeLabel>()(); // ประเภท (TBox)
  TextColumn get name => text()(); // ตัวอักษร เช่น "木", "森", "食べる"
  TextColumn get properties => text().nullable()(); // JSON string สำหรับเก็บ Metadata เช่น คำแปล, เสียงอ่าน
  
  @override
  Set<Column> get primaryKey => {id};
}

// ABox (Edges): ตารางเก็บ Instance ของความสัมพันธ์
@DataClassName('KGEdge')
class KGEdges extends Table {
  TextColumn get id => text()();
  TextColumn get sourceId => text().references(KGNodes, #id)();
  TextColumn get targetId => text().references(KGNodes, #id)();
  IntColumn get relationType => intEnum<KGRelationType>()(); // ชนิดความสัมพันธ์ (RBox)
  RealColumn get confidence => real().withDefault(const Constant(1.0))(); // น้ำหนักของเส้นเชื่อม
  TextColumn get metadata => text().nullable()(); // JSON string สำหรับข้อมูลเพิ่มเติมของเส้นเชื่อม
  
  @override
  Set<Column> get primaryKey => {id};
  
  // ป้องกันการสร้างความสัมพันธ์ซ้ำซ้อน
  @override
  List<Set<Column>> get uniqueKeys => [{sourceId, targetId, relationType}];
}
