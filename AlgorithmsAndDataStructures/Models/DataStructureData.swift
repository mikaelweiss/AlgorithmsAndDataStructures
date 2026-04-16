import SwiftUI

enum DataStructureData {
    static let sections: [TopicSection] = [
        arraysSection,
        queuesSection,
        listsSection,
        treesSection,
        hashesSection,
        setsSection,
        graphsSection,
    ]

    // MARK: - Arrays

    static let arraysSection = TopicSection(
        id: "ds-arrays",
        title: "Arrays",
        subtitle: nil,
        color: .amethyst,
        systemImage: "square.grid.2x2.fill",
        items: [
            TopicItem(id: "ds-array2d", title: "Array 2D",
                      subtitle: "A two-dimensional array with fixed dimensions. Useful for board games.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Array2D/README.markdown"),
            TopicItem(id: "ds-bitset", title: "Bit Set",
                      subtitle: "A fixed-size sequence of n bits.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Bit%20Set/README.markdown"),
            TopicItem(id: "ds-fixed-array", title: "Fixed Array Size",
                      subtitle: "When you know beforehand how large your data will be, it might be more efficient to use an old-fashioned array with a fixed size.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Fixed%20Size%20Array/README.markdown"),
            TopicItem(id: "ds-ordered-array", title: "Ordered Array",
                      subtitle: "An array that is always sorted.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Ordered%20Array/README.markdown"),
            TopicItem(id: "ds-rootish", title: "Rootish Array Stack",
                      subtitle: "A space and time efficient variation on Swift arrays.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Rootish%20Array%20Stack/README.md"),
        ]
    )

    // MARK: - Queues

    static let queuesSection = TopicSection(
        id: "ds-queues",
        title: "Queues",
        subtitle: nil,
        color: .newBlue,
        systemImage: "arrow.right.circle.fill",
        items: [
            TopicItem(id: "ds-stack", title: "Stack",
                      subtitle: "Last-in, first-out!",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Stack/README.markdown"),
            TopicItem(id: "ds-queue", title: "Queue",
                      subtitle: "First-in, first-out!",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Queue/README.markdown"),
            TopicItem(id: "ds-deque", title: "Deque",
                      subtitle: "A double-ended queue.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Deque/README.markdown"),
            TopicItem(id: "ds-priority-queue", title: "Priority Queue",
                      subtitle: "A queue where the most important element is always at the front.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Priority%20Queue/README.markdown"),
            TopicItem(id: "ds-ring-buffer", title: "Ring Buffer",
                      subtitle: "Also known as a circular buffer. An array of a certain size that conceptually wraps around back to the beginning.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Ring%20Buffer/README.markdown"),
        ]
    )

    // MARK: - Lists

    static let listsSection = TopicSection(
        id: "ds-lists",
        title: "Lists",
        subtitle: nil,
        color: .coral,
        systemImage: "list.bullet",
        items: [
            TopicItem(id: "ds-linked-list", title: "Linked List",
                      subtitle: "A sequence of data items connected through links. Covers both singly and doubly linked lists.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Linked%20List/README.markdown"),
            TopicItem(id: "ds-skip-list", title: "Skip List",
                      subtitle: "Skip List is a probabilistic data-structure with same logarithmic time bound and efficiency as AVL/ or Red-Black tree and provides a clever compromise to efficiently support search and update operations.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Skip-List/README.md"),
        ]
    )

    // MARK: - Trees

    static let treesSection = TopicSection(
        id: "ds-trees",
        title: "Trees",
        subtitle: nil,
        color: .newYellow,
        systemImage: "leaf.fill",
        items: [
            TopicItem(id: "ds-tree", title: "Tree",
                      subtitle: "A general-purpose tree structure.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Tree/README.markdown"),
            TopicItem(id: "ds-binary-tree", title: "Binary Tree",
                      subtitle: "A tree where each node has at most two children.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Binary%20Tree/README.markdown"),
            TopicItem(id: "ds-bst", title: "Binary Search Tree",
                      subtitle: "A binary tree that orders its nodes in a way that allows for fast queries.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Binary%20Search%20Tree/README.markdown"),
            TopicItem(id: "ds-red-black", title: "Red-Black Tree",
                      subtitle: "A self balancing binary search tree.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Red-Black%20Tree/README.markdown"),
            TopicItem(id: "ds-splay", title: "Splay Tree",
                      subtitle: "A self balancing binary search tree that enables fast retrieval of recently updated elements.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Splay%20Tree/readme.md"),
            TopicItem(id: "ds-threaded-bt", title: "Threaded Binary Tree",
                      subtitle: "A binary tree that maintains a few extra variables for cheap and fast in-order traversals.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Threaded%20Binary%20Tree/README.markdown"),
            TopicItem(id: "ds-segment-tree", title: "Segment Tree",
                      subtitle: "Can quickly compute a function over a portion of an array.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Segment%20Tree/README.markdown"),
            TopicItem(id: "ds-sparse-table", title: "Sparse Table",
                      subtitle: "Another take on quickly computing a function over a portion of an array, but this time we'll make it even quicker!",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Sparse%20Table/README.markdown"),
            TopicItem(id: "ds-heap", title: "Heap",
                      subtitle: "A binary tree stored in an array, so it doesn't use pointers. Makes a great priority queue.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Heap/README.markdown"),
            TopicItem(id: "ds-fibonacci-heap", title: "Fibonacci Heap",
                      subtitle: nil,
                      resourceUrl: ""),
            TopicItem(id: "ds-trie", title: "Trie",
                      subtitle: "A special type of tree used to store associative data structures.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Trie/ReadMe.md"),
            TopicItem(id: "ds-btree", title: "B-Tree",
                      subtitle: "A self-balancing search tree, in which nodes can have more than two children.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/B-Tree/README.md"),
            TopicItem(id: "ds-quadtree", title: "QuadTree",
                      subtitle: "A tree with 4 children.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/QuadTree/README.md"),
            TopicItem(id: "ds-octree", title: "Octree",
                      subtitle: "A tree with 8 children.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Octree/README.md"),
        ]
    )

    // MARK: - Hashing

    static let hashesSection = TopicSection(
        id: "ds-hashes",
        title: "Hashes",
        subtitle: nil,
        color: .newGreen,
        systemImage: "number",
        items: [
            TopicItem(id: "ds-hash-table", title: "Hash Table",
                      subtitle: "Allows you to store and retrieve objects by a key. This is how the dictionary type is usually implemented.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Hash%20Table/README.markdown"),
            TopicItem(id: "ds-hash-functions", title: "Hash Functions",
                      subtitle: nil,
                      resourceUrl: ""),
        ]
    )

    // MARK: - Sets

    static let setsSection = TopicSection(
        id: "ds-sets",
        title: "Sets",
        subtitle: nil,
        color: .newLightBlue,
        systemImage: "circle.grid.cross.fill",
        items: [
            TopicItem(id: "ds-bloom-filter", title: "Bloom Filter",
                      subtitle: "A constant-memory data structure that probabilistically tests whether an element is in a set.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Bloom%20Filter/README.markdown"),
            TopicItem(id: "ds-hash-set", title: "Hash Set",
                      subtitle: "A set implemented using a hash table.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Hash%20Set/README.markdown"),
            TopicItem(id: "ds-multi-set", title: "Multi Set",
                      subtitle: "A set where the number of times an element is added matters. (Also known as a bag.)",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Multiset/README.markdown"),
            TopicItem(id: "ds-ordered-set", title: "Ordered Set",
                      subtitle: "A set where the order of items matters.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Ordered%20Set/README.markdown"),
        ]
    )

    // MARK: - Graphs

    static let graphsSection = TopicSection(
        id: "ds-graphs",
        title: "Graphs",
        subtitle: nil,
        color: .newPink,
        systemImage: "point.3.connected.trianglepath.dotted",
        items: [
            TopicItem(id: "ds-graph", title: "Graph",
                      subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Graph/README.markdown"),
            TopicItem(id: "ds-bfs", title: "Breadth-First Search",
                      subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Breadth-First%20Search/README.markdown"),
            TopicItem(id: "ds-dfs", title: "Depth-First Search",
                      subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Depth-First%20Search/README.markdown"),
            TopicItem(id: "ds-shortest-path", title: "Shortest Path",
                      subtitle: "On an unweighted tree",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Shortest%20Path%20(Unweighted)/README.markdown"),
            TopicItem(id: "ds-sssp", title: "Single-Source Shortest Paths",
                      subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Single-Source%20Shortest%20Paths%20(Weighted)/README.markdown"),
            TopicItem(id: "ds-mst-unweighted", title: "Minimum Spanning Tree (Unweighted)",
                      subtitle: "On an unweighted tree",
                      resourceUrl: "https://github.com/raywenderlich/swift-algorithm-club/blob/master/Minimum%20Spanning%20Tree%20(Unweighted)/README.markdown"),
            TopicItem(id: "ds-mst", title: "Minimum Spanning Tree",
                      subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Minimum%20Spanning%20Tree/README.markdown"),
            TopicItem(id: "ds-all-pairs", title: "All-Pairs Shortest Paths",
                      subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/All-Pairs%20Shortest%20Paths/README.markdown"),
            TopicItem(id: "ds-dijkstra", title: "Dijkstra's Shortest Path Algorithm",
                      subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Dijkstra%20Algorithm/README.md"),
        ]
    )
}
