//
//  Color+TweetCounter.swift
//  Presentation
//
//  Created by Al-attar on 05/09/2025.
//

import SwiftUI

// MARK: - Color Constants
extension Color {
    static let lightBlueBox = Color(red: 230/255, green: 246/255, blue: 254/255)
    static let copyButtonGreen = Color(hex: "#00A970")
    static let clearButtonRed = Color(hex: "#DC0125")
    static let postButtonBlue = Color(hex: "#03A9F4")

    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")

        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255

        self.init(red: r, green: g, blue: b)
    }
}
