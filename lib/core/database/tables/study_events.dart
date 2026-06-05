import 'package:drift/drift.dart';
import 'users.dart';
import 'cards.dart';

/// Event-sourced append-only log.
///
/// Each row is immutable after insert. The (deviceId, deviceSeq) UNIQUE pair
/// mirrors the PostgreSQL constraint `unique_device_sync`, so both sides reject
/// duplicate syncs — the "gฎเหล็ก" idempotency rule.
class StudyEvents extends Table {
  /// UUID v4 generated on-device (not a server sequence).
  TextColumn get id => text()();

  TextColumn get userId => text().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get cardId => text().nullable().references(Cards, #id, onDelete: KeyAction.cascade)();

  /// Discriminator: 'LOG_REVIEW' | 'DEDUCT_HEART' | 'ADD_GEMS' | 'UNLOCK_LEVEL'
  TextColumn get eventType => text()();

  /// FSRS rating 1–4 (Again / Hard / Good / Easy). Null for non-review events.
  IntColumn get ratingScore => integer().nullable()();

  /// Milliseconds the card was shown before the user responded.
  IntColumn get reviewDurationMs => integer().nullable()();

  /// Device hardware ID (from device_info_plus).  Used as part of the
  /// idempotency key so the server can detect duplicate syncs.
  TextColumn get deviceId => text()();

  /// Monotonically-increasing per-device counter.  Combined with [deviceId]
  /// this forms the server-side UNIQUE (device_id, device_seq) constraint.
  IntColumn get deviceSeq => integer()();

  /// Wall-clock time the event happened on the device.
  DateTimeColumn get happenedAt => dateTime()();

  /// true  = not yet synced to the server (dirty)
  /// false = server acknowledged, safe to compact
  BoolColumn get dirty => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};

  /// Mirrors PostgreSQL: CONSTRAINT unique_device_sync UNIQUE (device_id, device_seq)
  @override
  List<Set<Column>> get uniqueKeys => [
    {deviceId, deviceSeq}
  ];
}
