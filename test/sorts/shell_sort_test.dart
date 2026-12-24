import 'package:algorithms_ongikan/sorts/shell_sort.dart';
import 'package:test/test.dart';

void main() {
  late List<int> randomList,
      sortedRandomListAscending,
      sortedRandomListDescending;
  late List<String> emptyList;

  bool ascendingFn(left, right) => left <= right;
  bool descendingFn(left, right) => left >= right;

  setUp(() {
    emptyList = [];
    randomList = [2, 4, 2, 1, -1, 0, 20];
    sortedRandomListAscending = [-1, 0, 1, 2, 2, 4, 20];
    sortedRandomListDescending = [20, 4, 2, 2, 1, 0, -1];
  });

  test('Shell Sort', () {
    expect(shellSort(randomList), equals(sortedRandomListAscending));
    expect(
        shellSort(randomList, ascendingFn), equals(sortedRandomListAscending));
    expect(shellSort(randomList, descendingFn),
        equals(sortedRandomListDescending));

    expect(shellSort(emptyList), equals(emptyList));
    expect(shellSort(emptyList, ascendingFn), equals(emptyList));
    expect(shellSort(emptyList, descendingFn), equals(emptyList));
  });
}
