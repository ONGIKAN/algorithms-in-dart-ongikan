import 'common.dart';

/// Cocktail Shaker Sort (bidirectional bubble sort).
///
/// Like bubble sort, but each pass sweeps in alternating directions: left to
/// right bubbles the largest element into place, then right to left sinks the
/// smallest. It can move small elements near the end of the list faster than
/// plain bubble sort.
List<T> cocktailSort<T extends Comparable>(List<T> list,
    [Comparator<T> compareFn = ascendingFn]) {
  var start = 0;
  var end = list.length - 1;
  var swapped = true;

  while (swapped) {
    swapped = false;

    for (var i = start; i < end; i++) {
      if (!compareFn(list[i], list[i + 1])) {
        swap(list, i, i + 1);
        swapped = true;
      }
    }

    if (!swapped) break;
    end--;

    swapped = false;
    for (var i = end - 1; i >= start; i--) {
      if (!compareFn(list[i], list[i + 1])) {
        swap(list, i, i + 1);
        swapped = true;
      }
    }

    start++;
  }

  return list;
}
