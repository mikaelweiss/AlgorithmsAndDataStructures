import SwiftUI

extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        var rgbValue: UInt64 = 0
        scanner.scanHexInt64(&rgbValue)
        let r = Double((rgbValue & 0xFF0000) >> 16) / 255.0
        let g = Double((rgbValue & 0x00FF00) >> 8) / 255.0
        let b = Double(rgbValue & 0x0000FF) / 255.0
        self.init(red: r, green: g, blue: b)
    }

    static let coral = Color(red: 1.00, green: 0.32, blue: 0.29)
    static let newGreen = Color(hex: "53D86A")
    static let amethyst = Color(hex: "595BD4")
    static let newOrange = Color(hex: "FE9526")
    static let newPink = Color(hex: "FD3259")
    static let newBlue = Color(hex: "167FFC")
    static let newYellow = Color(hex: "FFCB3F")
    static let newLightBlue = Color(hex: "3CABDB")
}
