import 'package:flutter_test/flutter_test.dart';
import 'package:week15_secure_mobile_development/core/token_store.dart';

class FakeTokenStore implements TokenStore {
  final Map<String, String?> _store = {};
  @override
  Future<void> writeAccessToken(String token) async {
    _store['access_token'] = token;
  }

  @override
  Future<String?> readAccessToken() async => _store['access_token'];

  @override
  Future<void> deleteAccessToken() async => _store.remove('access_token');

  @override
  Future<void> writeRefreshToken(String token) async {
    _store['refresh_token'] = token;
  }

  @override
  Future<String?> readRefreshToken() async => _store['refresh_token'];

  @override
  Future<void> clearAll() async => _store.clear();
}

void main() {
  group('TokenStore Security Tests', () {
    late FakeTokenStore fakeStore;

    setUp(() {
      fakeStore = FakeTokenStore();
    });

    test('Menyimpan token harus menyimpan string non-kosong', () async {
      await fakeStore.writeAccessToken(
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.test',
      );
      expect(await fakeStore.readAccessToken(), isNotNull);
      expect(await fakeStore.readAccessToken(), startsWith('eyJhbGci'));
    });

    test('Membaca token kosong harus mengembalikan null', () async {
      expect(await fakeStore.readAccessToken(), isNull);
    });

    test('Menghapus token harus mengembalikan null', () async {
      await fakeStore.writeAccessToken('test_token_abc');
      await fakeStore.deleteAccessToken();
      expect(await fakeStore.readAccessToken(), isNull);
    });

    test('clearAll menghapus semua token', () async {
      await fakeStore.writeAccessToken('access_token');
      await fakeStore.writeRefreshToken('refresh_token');
      await fakeStore.clearAll();
      expect(await fakeStore.readAccessToken(), isNull);
      expect(await fakeStore.readRefreshToken(), isNull);
    });
  });
}
