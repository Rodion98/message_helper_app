import 'dart:developer';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:message_helper_project/features/active_clients/data/hive_adapters/client_adapter_model.dart';

const String boxActiveClients = 'activeClients';
const String boxArchiveClients = 'archiveClients';

@preResolve
@singleton
class HiveStorageService {
  HiveStorageService._();

  @factoryMethod
  static Future<HiveStorageService> create() async {
    await Hive.initFlutter();
    try {
      Hive.registerAdapter(ClientHiveModelAdapter());
    } catch (_) {
      // игнор: адаптер уже зарегистрирован (hot reload / повторный запуск)
    }
    return HiveStorageService._();
  }

  // ---------- Типобезопасные обёртки ----------
  Future<void> put<T>(String boxName, dynamic key, T value) async {
    final box = await _ensureBox<T>(boxName);
    await box.put(key, value);
  }

  Future<T?> get<T>(String boxName, dynamic key) async {
    final box = await _ensureBox<T>(boxName);
    return box.get(key);
  }

  // ВАЖНО: delete/contains/watch с типовым параметром, чтобы не разъезжались generic-и
  Future<void> deleteTyped<T>(String boxName, dynamic key) async {
    final box = await _ensureBox<T>(boxName);
    await box.delete(key);
  }

  Future<bool> containsKeyTyped<T>(String boxName, dynamic key) async {
    final box = await _ensureBox<T>(boxName);
    return box.containsKey(key);
  }

  Future<List<T>> values<T>(String boxName) async {
    final box = await _ensureBox<T>(boxName);
    final list = box.values.toList();
    log('[Hive] values box="$boxName" len=${list.length}', name: 'Hive');
    return list;
  }

  Future<Stream<BoxEvent>> watchTyped<T>(String boxName, {dynamic key}) async {
    final box = await _ensureBox<T>(boxName);
    return box.watch(key: key);
  }

  // Можно оставить и нетипизированные версии, если где-то нужны,
  // но в нашем коде — используем *Typed*.
  Future<void> clear(String boxName) async {
    final box = await _ensureBox<dynamic>(boxName);
    await box.clear();
  }

  Future<Iterable<dynamic>> keys(String boxName) async {
    final box = await _ensureBox<dynamic>(boxName);
    return box.keys;
  }

  // ---------- Вспомогательное ----------
  Future<Box<T>> _ensureBox<T>(String name) async {
    if (Hive.isBoxOpen(name)) {
      log('[Hive] box "$name" already open as <$T>', name: 'Hive');
      // Если бокс открыт с другим T, этот вызов бросит HiveError — это то, что нам и нужно поймать в логах.
      return Hive.box<T>(name);
    }
    log('[Hive] opening box "$name" as <$T> first time', name: 'Hive');
    return Hive.openBox<T>(name);
  }
}
