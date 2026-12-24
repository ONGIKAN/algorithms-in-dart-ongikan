import 'package:algorithms_ongikan/graph/union_find.dart';
import 'package:algorithms_ongikan/heaps/base.dart';
import 'package:test/test.dart';

void main() {
  test('Elements start in independent sets', () {
    final uf = UnionFind(4);

    expect(uf.connected(0, 1), isFalse);
    expect(uf.connected(2, 3), isFalse);
    expect(uf.length, equals(4));
  });

  test('Union connects the two members of a fresh set', () {
    final uf = UnionFind(4);

    expect(uf.union(0, 1), isTrue);
    expect(uf.connected(0, 1), isTrue);
    expect(uf.connected(1, 0), isTrue);
    expect(uf.connected(0, 2), isFalse);
  });

  test('Connectivity is transitive across several unions', () {
    final uf = UnionFind(6);

    uf.union(0, 1);
    uf.union(1, 2);
    uf.union(3, 4);

    expect(uf.connected(0, 2), isTrue);
    expect(uf.connected(2, 0), isTrue);
    expect(uf.connected(2, 3), isFalse);

    uf.union(2, 3);
    expect(uf.connected(2, 3), isTrue);
    expect(uf.connected(0, 4), isTrue);
  });

  test('Union of already-connected elements returns false', () {
    final uf = UnionFind(3);

    uf.union(0, 1);
    expect(uf.union(0, 1), isFalse);
    expect(uf.union(1, 0), isFalse);
  });

  test('Out-of-range element throws InvalidIndexError', () {
    final uf = UnionFind(3);

    expect(() => uf.find(3), throwsA(isA<InvalidIndexError>()));
    expect(() => uf.find(-1), throwsA(isA<InvalidIndexError>()));
  });
}
