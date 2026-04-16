import SwiftUI

enum AlgorithmData {
    static let sections: [TopicSection] = [
        introductionSection,
        gettingStartedSection,
        searchingSection,
        stringSearchSection,
        sortingSection,
        compressionSection,
        miscSection,
        mathSection,
        machineLearningSection,
    ]

    // MARK: - Introduction

    static let introductionSection = TopicSection(
        id: "algo-introduction",
        title: "Introduction",
        subtitle: nil,
        color: .coral,
        systemImage: "star.fill",
        items: [
            TopicItem(
                id: "intro-what",
                title: "What are algorithms and data structures?",
                subtitle: "Pancakes!",
                resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/What%20are%20Algorithms.markdown",
                systemImage: "fork.knife"
            ),
            TopicItem(
                id: "intro-why",
                title: "Why learn algorithms?",
                subtitle: "Worried this isn't your cup of tea? Then read this.",
                resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Why%20Algorithms.markdown",
                systemImage: "questionmark.circle.fill"
            ),
            TopicItem(
                id: "intro-bigo",
                title: "Big-O notation",
                subtitle: "We often say things like, \"This algorithm is O(n).\" If you don't know what that means, read this first.",
                resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Big-O%20Notation.markdown",
                systemImage: "chart.line.uptrend.xyaxis"
            ),
            TopicItem(
                id: "intro-design",
                title: "Algorithm design techniques",
                subtitle: "How do you create your own algorithms?",
                resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Algorithm%20Design.markdown",
                systemImage: "function"
            ),
            TopicItem(
                id: "intro-contribute",
                title: "How to contribute",
                subtitle: "Report an issue to leave feedback, or submit a pull request.",
                resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/.github/CONTRIBUTING.md",
                systemImage: "arrow.triangle.branch"
            ),
        ]
    )

    // MARK: - Getting Started

    static let gettingStartedSection = TopicSection(
        id: "algo-getting-started",
        title: "Getting Started",
        subtitle: "If you're new to algorithms and data structures, here are a few good ones to start out with:",
        color: .coral,
        systemImage: "star.fill",
        items: [
            TopicItem(id: "gs-stack", title: "Stack", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Stack/README.markdown"),
            TopicItem(id: "gs-queue", title: "Queue", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Queue/README.markdown"),
            TopicItem(id: "gs-insertion-sort", title: "Insertion Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Insertion%20Sort/README.markdown"),
            TopicItem(id: "gs-binary-search", title: "Binary Search", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Binary%20Search/README.markdown"),
            TopicItem(id: "gs-bst", title: "Binary Search Tree", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Binary%20Search%20Tree/README.markdown"),
            TopicItem(id: "gs-merge-sort", title: "Merge Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Merge%20Sort/README.markdown"),
            TopicItem(id: "gs-boyer-moore", title: "Boyer Moore", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Boyer-Moore-Horspool/README.markdown"),
        ]
    )

    // MARK: - Searching

    static let searchingSection = TopicSection(
        id: "algo-searching",
        title: "Searching",
        subtitle: nil,
        color: .newGreen,
        systemImage: "magnifyingglass",
        items: [
            TopicItem(id: "search-linear", title: "Linear Search",
                      subtitle: "Find an element in an array.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Linear%20Search/README.markdown"),
            TopicItem(id: "search-count", title: "Count Occurrences",
                      subtitle: "Count how often a value appears in an array.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Count%20Occurrences/README.markdown"),
            TopicItem(id: "search-minmax", title: "Select Min / Max",
                      subtitle: "Find the minimum/maximum value in an array.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Select%20Minimum%20Maximum/README.markdown"),
            TopicItem(id: "search-kth", title: "Kth Largest Element",
                      subtitle: "Find the k-th largest element in an array, such as the median.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Kth%20Largest%20Element/README.markdown"),
            TopicItem(id: "search-sampling", title: "Selection Sampling",
                      subtitle: "Randomly choose a bunch of items from a collection.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Selection%20Sampling/README.markdown"),
            TopicItem(id: "search-union-find", title: "Union Find",
                      subtitle: "Keeps track of disjoint sets and lets you quickly merge them.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Union-Find/README.markdown"),
        ]
    )

    // MARK: - String Search

    static let stringSearchSection = TopicSection(
        id: "algo-string-search",
        title: "String Search",
        subtitle: nil,
        color: .amethyst,
        systemImage: "textformat.abc",
        items: [
            TopicItem(id: "str-brute", title: "Brute Force String Search",
                      subtitle: "A naive method",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Brute-Force%20String%20Search/README.markdown"),
            TopicItem(id: "str-kmp", title: "Knuth Morris Pratt",
                      subtitle: "A linear-time string algorithm that returns indexes of all occurrencies of a given pattern.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Knuth-Morris-Pratt/README.markdown"),
            TopicItem(id: "str-rabin-karp", title: "Rabin Karp",
                      subtitle: "Faster search by using hashing.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Rabin-Karp/README.markdown"),
            TopicItem(id: "str-lcs", title: "Longest Common Subsequence",
                      subtitle: "Find the longest sequence of characters that appear in the same order in both strings.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Longest%20Common%20Subsequence/README.markdown"),
            TopicItem(id: "str-z", title: "Z Algorithm",
                      subtitle: "Finds all instances of a pattern in a String, and returns the indexes of where the pattern starts within the String.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Z-Algorithm/README.markdown"),
        ]
    )

    // MARK: - Sorting

    static let sortingSection = TopicSection(
        id: "algo-sorting",
        title: "Sorting",
        subtitle: "It's fun to see how sorting algorithms work, but in practice you'll almost never have to provide your own sorting routines. Swift's own sort() is more than up to the job. But if you're curious, read on...",
        color: .newOrange,
        systemImage: "arrow.up.arrow.down",
        items: [
            TopicItem(id: "sort-selection", title: "Selection Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Selection%20Sort/README.markdown"),
            TopicItem(id: "sort-shell", title: "Shell Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Shell%20Sort/README.markdown"),
            TopicItem(id: "sort-quick", title: "Quick Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Quicksort/README.markdown"),
            TopicItem(id: "sort-heap", title: "Heap Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Heap%20Sort/README.markdown"),
            TopicItem(id: "sort-intro", title: "Intro Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Introsort/README.markdown"),
            TopicItem(id: "sort-counting", title: "Counting Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Counting%20Sort/README.markdown"),
            TopicItem(id: "sort-radix", title: "Radix Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Radix%20Sort/ReadMe.md"),
            TopicItem(id: "sort-topological", title: "Topological Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Topological%20Sort/README.markdown"),
            TopicItem(id: "sort-bubble", title: "Bubble Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Bubble%20Sort/README.markdown"),
            TopicItem(id: "sort-slow", title: "Slow Sort", subtitle: nil,
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Slow%20Sort/README.markdown"),
        ]
    )

    // MARK: - Compression

    static let compressionSection = TopicSection(
        id: "algo-compression",
        title: "Compression",
        subtitle: nil,
        color: .newPink,
        systemImage: "archivebox.fill",
        items: [
            TopicItem(id: "comp-rle", title: "Run Length Encoding",
                      subtitle: "Store repeated values as a single byte and a count.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Run-Length%20Encoding/README.markdown"),
            TopicItem(id: "comp-huffman", title: "Huffman Coding",
                      subtitle: "Store more common elements using a smaller number of bits.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Huffman%20Coding/README.markdown"),
        ]
    )

    // MARK: - Miscellaneous

    static let miscSection = TopicSection(
        id: "algo-misc",
        title: "Miscellaneous",
        subtitle: nil,
        color: .newBlue,
        systemImage: "ellipsis.circle.fill",
        items: [
            TopicItem(id: "misc-shuffle", title: "Shuffle",
                      subtitle: "Randomly rearranges the contents of an array.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Shuffle/README.markdown"),
            TopicItem(id: "misc-combo-sort", title: "Combo Sort",
                      subtitle: "An improve upon the Bubble Sort algorithm.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Comb%20Sort/README.markdown"),
            TopicItem(id: "misc-convex-hull", title: "Convex Hull",
                      subtitle: "The Convex Hull algorithm calculates the shape (made up from the points itself) containing all these points.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Convex%20Hull/README.md"),
            TopicItem(id: "misc-miller-rabin", title: "Miller Rabin",
                      subtitle: "Is the number a prime number?",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Miller-Rabin%20Primality%20Test/README.markdown"),
            TopicItem(id: "misc-minimum-coin", title: "Minimum Coin",
                      subtitle: "A showcase for dynamic programming.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/MinimumCoinChange/README.md"),
        ]
    )

    // MARK: - Math

    static let mathSection = TopicSection(
        id: "algo-math",
        title: "Math",
        subtitle: nil,
        color: .newYellow,
        systemImage: "function",
        items: [
            TopicItem(id: "math-gcd", title: "Greatest Common Denominator",
                      subtitle: "Special bonus: the least common multiple.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/GCD/README.markdown"),
            TopicItem(id: "math-perms", title: "Permutations & Combinations",
                      subtitle: "Get your combinatorics on!",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Combinatorics/README.markdown"),
            TopicItem(id: "math-shunting", title: "Shunting Yard",
                      subtitle: "Convert infix expressions to postfix.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Shunting%20Yard/README.markdown"),
            TopicItem(id: "math-karatsuba", title: "Karatsuba Multiplication",
                      subtitle: "Another take on elementary multiplication.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Karatsuba%20Multiplication/README.markdown"),
            TopicItem(id: "math-haversine", title: "Haversine Distance",
                      subtitle: "Calculating the distance between 2 points from a sphere.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/HaversineDistance/README.md"),
            TopicItem(id: "math-strassen", title: "Strassen Multiplication Matrix",
                      subtitle: "Efficient way to handle matrix multiplication.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Strassen%20Matrix%20Multiplication/README.markdown"),
        ]
    )

    // MARK: - Machine Learning

    static let machineLearningSection = TopicSection(
        id: "algo-ml",
        title: "Machine Learning",
        subtitle: nil,
        color: .newLightBlue,
        systemImage: "brain",
        items: [
            TopicItem(id: "ml-kmeans", title: "K Means Clustering",
                      subtitle: "Unsupervised classifier that partitions data into k clusters",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/K-Means/README.markdown"),
            TopicItem(id: "ml-linear-reg", title: "Linear Regression",
                      subtitle: "A technique for creating a model of the relationship between two (or more) variable quantities.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Linear%20Regression/README.markdown"),
            TopicItem(id: "ml-naive-bayes", title: "Naive Bayes Classifier",
                      subtitle: "The goal of a classifier is to predict the class of a given data entry based on previously fed data and its features.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Naive%20Bayes%20Classifier/README.md"),
            TopicItem(id: "ml-simulated-annealing", title: "Simulated Annealing",
                      subtitle: "Probabilistic technique for approximating the global maxima in a (often discrete) large search space.",
                      resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Simulated%20annealing/README.md"),
        ]
    )
}
