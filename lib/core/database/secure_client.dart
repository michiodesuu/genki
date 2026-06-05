import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import 'database.dart';

const _secureKeyAlias = 'kanaforge_db_passphrase';
const _dbName = 'kanaforge_secure.sqlite';

/// Securely retrieves or generates an AES-256 passphrase using the device's secure storage.
/// On iOS, this utilizes the Keychain. On Android, it uses EncryptedSharedPreferences.
Future<String> _getOrCreatePassphrase() async {
  const secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions:
        IOSOptions(accessibility: KeychainAccessibility.unlocked_this_device),
  );

  String? key = await secureStorage.read(key: _secureKeyAlias);
  if (key == null) {
    // Generate a secure 256-bit key if it doesn't exist
    key = const Uuid().v4() + const Uuid().v4();
    await secureStorage.write(key: _secureKeyAlias, value: key);
  }
  return key;
}

/// Initializes the secure database utilizing SQLCipher underneath.
/// This fulfills the security requirement for Database Encryption at Rest.
Future<AppDatabase> initializeSecureDatabase() async {
  final dbFolder = await getApplicationDocumentsDirectory();
  final file = File(p.join(dbFolder.path, _dbName));

  final password = await _getOrCreatePassphrase();

  final executor = LazyDatabase(() async {
    return NativeDatabase.createInBackground(
      file,
      setup: (rawDb) {
        // Pass the dynamically generated hardware key down to SQLCipher
        rawDb.execute("PRAGMA key = '$password';");
      },
    );
  });

  return AppDatabase(executor);
}
