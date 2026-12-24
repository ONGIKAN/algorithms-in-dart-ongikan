import '../heaps/base.dart';

/// Union-Find (Disjoint Set Union) over integer elements, with path
/// compression and union by rank.
///
/// Tracks which elements belong to the same connected set and supports merging
/// two sets efficiently.
class UnionFind {
  final List<int> _parent;
  final List<int> _rank;

  /// Creates a union-find structure over `n` independent elements, numbered
  /// `0` through `n - 1`.
  UnionFind(int n)
      : _parent = List<int>.generate(n, (i) => i),
        _rank = List<int>.filled(n, 0);

  /// Finds the representative (root) of the set containing `element`,
  /// compressing the path on the way back up.
  int find(int element) {
    if (element < 0 || element >= _parent.length) {
      throw InvalidIndexError();
    }

    if (_parent[element] != element) {
      _parent[element] = find(_parent[element]);
    }

    return _parent[element];
  }

  /// Unites the sets containing `a` and `b`. Returns `true` when they were in
  /// different sets and were merged, `false` when they were already connected.
  bool union(int a, int b) {
    var rootA = find(a);
    var rootB = find(b);

    if (rootA == rootB) return false;

    if (_rank[rootA] < _rank[rootB]) {
      _parent[rootA] = rootB;
    } else if (_rank[rootA] > _rank[rootB]) {
      _parent[rootB] = rootA;
    } else {
      _parent[rootB] = rootA;
      _rank[rootA]++;
    }

    return true;
  }

  /// Checks whether `a` and `b` belong to the same set.
  bool connected(int a, int b) => find(a) == find(b);

  /// Number of elements tracked by this structure.
  int get length => _parent.length;
}
