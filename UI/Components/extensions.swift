//
//  extensions.swift
//  TODOApp
//
//  Created by Wagdi Kala on 02/01/2026.
//

import SwiftUI

import SwiftUI

extension Color {
    // 1. Remove '?'
    // 2. Add a fallback default so it never fails
    init(hex: String, fallback: Color = .black) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        let scanner = Scanner(string: hexSanitized)

        // 3. If scanning fails, assign the fallback and return
        guard scanner.scanHexInt64(&rgb) else {
            self = fallback
            return
        }

        let length = hexSanitized.count
        let red, green, blue, alpha: Double
        
        // 4. If length is wrong, assign the fallback and return
        if length == 6 {
            red = Double((rgb & 0xFF0000) >> 16) / 255.0
            green = Double((rgb & 0x00FF00) >> 8) / 255.0
            blue = Double(rgb & 0x0000FF) / 255.0
            alpha = 1.0
        } else if length == 8 {
            red = Double((rgb & 0xFF000000) >> 24) / 255.0
            green = Double((rgb & 0x00FF0000) >> 16) / 255.0
            blue = Double((rgb & 0x0000FF00) >> 8) / 255.0
            alpha = Double(rgb & 0x000000FF) / 255.0
        } else {
            self = fallback
            return
        }
        
        self.init(red: red, green: green, blue: blue, opacity: alpha)
    }
}
