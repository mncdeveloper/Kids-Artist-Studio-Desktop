import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/core/errors/failure_mapper.dart';
import 'package:kids_draw_pro/core/exceptions/app_exception.dart';
import 'package:kids_draw_pro/shared/models/shared_models.dart';

/// ETS-06 pattern reference.
///
/// This file is deliberately NOT a real feature — it proves the canonical
/// storage wiring every Hive-backed feature must follow, against a real
/// temp-directory Hive box with a hand-written TypeAdapter:
///
///   1. Datasource reads/writes a typed box and throws AppException
///      (CacheException on a miss, DataSourceException on Hive I/O failure).
///   2. Repository catches everything and maps via [FailureMapper] — the
///      single AppException -> Failure boundary.
///   3. Controller surfaces the result through ViewState.guard (ETS-05).
///
/// Feature models/adapters/repositories ship with their feature milestones;
/// the types below are test-only stand-ins.

const String _itemBoxName = 'stored_items_pattern';

class _StoredItem {
  const _StoredItem({required this.id, required this.label});

  final String id;
  final String label;
}

class _StoredItemAdapter extends TypeAdapter<_StoredItem> {
  @override
  final int typeId = 100;

  @override
  _StoredItem read(BinaryReader reader) =>
      _StoredItem(id: reader.readString(), label: reader.readString());

  @override
  void write(BinaryWriter writer, _StoredItem obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.label);
  }
}

/// Stand-in for a feature `infrastructure/datasources/` class.
class _StoredItemDataSource {
  _StoredItemDataSource(this._box);

  final Box<_StoredItem> _box;

  Future<_StoredItem> fetch(String id) async {
    try {
      final item = _box.get(id);
      if (item == null) {
        throw CacheException('Stored item "$id" not found');
      }
      return item;
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException('Failed to read stored item "$id"',
          cause: error);
    }
  }

  Future<void> save(_StoredItem item) async {
    try {
      await _box.put(item.id, item);
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException('Failed to write stored item "${item.id}"',
          cause: error);
    }
  }
}

abstract interface class _ItemRepository {
  Future<_StoredItem> fetch(String id);
}

/// Stand-in for a feature `infrastructure/repositories/` class.
class _HiveItemRepository implements _ItemRepository {
  _HiveItemRepository(this._datasource);

  final _StoredItemDataSource _datasource;

  @override
  Future<_StoredItem> fetch(String id) async {
    try {
      return await _datasource.fetch(id);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }
}

void main() {
  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('kids_draw_pro_storage');
    Hive.init(tempDir.path);
    Hive.registerAdapter(_StoredItemAdapter());
    await Hive.openBox<_StoredItem>(_itemBoxName);
  });

  tearDownAll(() async {
    await Hive.close();
    await Hive.deleteFromDisk();
    await tempDir.delete(recursive: true);
  });

  test('datasource writes and reads a value through a typed box', () async {
    final datasource =
        _StoredItemDataSource(Hive.box<_StoredItem>(_itemBoxName));

    await datasource.save(const _StoredItem(id: 'a', label: 'hello'));

    final item = await datasource.fetch('a');
    expect(item.id, 'a');
    expect(item.label, 'hello');
  });

  test('datasource throws CacheException when an item is missing', () async {
    final datasource =
        _StoredItemDataSource(Hive.box<_StoredItem>(_itemBoxName));

    await expectLater(
      datasource.fetch('missing'),
      throwsA(isA<CacheException>()),
    );
  });

  test('repository maps AppException to a typed Failure at the boundary',
      () async {
    final repository = _HiveItemRepository(
      _StoredItemDataSource(Hive.box<_StoredItem>(_itemBoxName)),
    );

    await expectLater(
      repository.fetch('missing'),
      throwsA(
        isA<NotFoundFailure>().having(
          (f) => f.message,
          'message',
          contains('missing'),
        ),
      ),
    );
  });

  test('repository Failure reaches the controller as ViewFailure (ETS-05)',
      () async {
    final repository = _HiveItemRepository(
      _StoredItemDataSource(Hive.box<_StoredItem>(_itemBoxName)),
    );

    final state =
        await ViewState.guard<_StoredItem>(() => repository.fetch('missing'));

    expect(state, isA<ViewFailure<_StoredItem>>());
    expect((state as ViewFailure<_StoredItem>).failure, isA<NotFoundFailure>());
  });
}
