import 'common.dart';

/// Shell Sort (diminishing increment / gap insertion sort).
///
/// Starts with a large gap between compared elements and shrinks the gap on
/// each pass, so misplaced elements can move long distances before the
/// final insertion-sort-like pass over adjacent elements.
List<T> shellSort<T extends Comparable>(List<T> list,
    [Comparator<T> compareFn = ascendingFn]) {
  var n = list.length;

  for (var gap = n ~/ 2; gap > 0; gap ~/= 2) {
    for (var i = gap; i < n; i++) {
      var key = list[i];
      var j = i;

      while (j >= gap && !compareFn(list[j - gap], key)) {
        list[j] = list[j - gap];
        j -= gap;
      }

      list[j] = key;
    }
  }

  return list;
}
