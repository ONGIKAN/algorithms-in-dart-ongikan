import 'package:algorithms_ongikan/graph/bfs.dart';
import 'package:algorithms_ongikan/graph/simple_graph.dart';
import 'package:algorithms_ongikan/graph/vertex.dart';
import 'package:test/test.dart';

void main() {
  late SimpleGraph graph;
  late Vertex u, v, w, x, y, z;

  void initializeVertices() {
    u = Vertex('U');
    v = Vertex('V');
    w = Vertex('W');
    x = Vertex('X');
    y = Vertex('Y');
    z = Vertex('Z');
  }

  setUp(() {
    initializeVertices();
    graph = SimpleGraph(isDigraph: true);
    /*    v --- y
         /      |
        u ----- z
         \
          w -- x
    */
    graph.addEdge(u, v);
    graph.addEdge(u, w);
    graph.addEdge(u, z);
    graph.addEdge(v, y);
    graph.addEdge(w, x);
    graph.addEdge(y, z);
  });

  test('Test BFS', () {
    var traversal = traverse(graph, u);
    expect(traversal.visits, equals([u, v, w, z, y, x]));

    traversal = traverse(graph, w);
    expect(traversal.visits, <Vertex>[w, x]);

    traversal = traverse(graph, z);
    expect(traversal.visits, <Vertex>[z]);
  });
}
