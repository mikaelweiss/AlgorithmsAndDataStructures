import Foundation

enum PuzzleData {
    static let sectionInfo = "A lot of software developer interview questions consist of algorithmic puzzles. Here is a small selection of fun ones."

    static let puzzles: [TopicItem] = [
        TopicItem(id: "puzzle-two-sum", title: "Two-Sum Problem",
                  subtitle: "Given an array of integers and an integer target, return the indices of two numbers that add up to the target.",
                  resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Two-Sum%20Problem/README.markdown"),
        TopicItem(id: "puzzle-three-sum", title: "Three-Sum/Four-Sum Problem",
                  subtitle: "3Sum and 4Sum are extensions of a popular algorithm question, the 2Sum.",
                  resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/3Sum%20and%204Sum/README.md"),
        TopicItem(id: "puzzle-fizz-buzz", title: "Fizz Buzz",
                  subtitle: "Fizz buzz is a group word game for children to teach them about division. Players take turns to count incrementally, replacing any number divisible by three with the word \"fizz\", and any number divisible by five with the word \"buzz\".",
                  resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Fizz%20Buzz/README.markdown"),
        TopicItem(id: "puzzle-monty-hall", title: "Monty Hall Problem",
                  subtitle: "Congrats! You've reached the final round of the popular Monty Hall game show. Monty, the show host, gives you the choice between 3 doors. Behind one of the doors is a prize (a new car? a trip to Hawaii? a microwave oven?), the other two are empty.",
                  resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Monty%20Hall%20Problem/README.markdown"),
        TopicItem(id: "puzzle-palindromes", title: "Finding Palindromes",
                  subtitle: "A palindrome is a word or phrase that is spelled the exact same when reading it forwards or backward. Palindromes are allowed to be lowercase or uppercase, contain spaces, punctuation, and word dividers.",
                  resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Palindromes/README.markdown"),
        TopicItem(id: "puzzle-dining-philosophers", title: "Dining Philosophers",
                  subtitle: "The dining philosophers problem Algorithm implemented in Swift (concurrent algorithm design to illustrate synchronization issues and techniques for resolving them using GCD and Semaphore in Swift)",
                  resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/DiningPhilosophers/README.md"),
        TopicItem(id: "puzzle-egg-drop", title: "Egg Drop Problem",
                  subtitle: "The egg drop problem is an interview question popularized by Google. The premise is simple; You're given a task to evaluate the shatter resistance of unknown objects by dropping them at a certain height.",
                  resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Egg%20Drop%20Problem/README.markdown"),
        TopicItem(id: "puzzle-encode-decode-tree", title: "Encoding and Decoding Binary Tree",
                  subtitle: "Trees are complex structures. Unlike linear collections such as arrays or linked lists, trees are non-linear and each element in a tree has positional information such as the parent-child relationship between nodes.",
                  resourceUrl: "https://raw.githubusercontent.com/raywenderlich/swift-algorithm-club/master/Encode%20and%20Decode%20Tree/readme.md"),
    ]
}
