//
//  ColorFamily.swift
//  ColorZen
//

import SwiftUI

struct ColorFamily: Identifiable, Hashable {
    let id: String
    let name: String
    /// Hex values, lightest to darkest — this is the correct sort order for the game.
    let shades: [String]

    static let all: [ColorFamily] = [
        ColorFamily(id: "red", name: "Red", shades: [
            "#FFE5E5", "#FFB3B3", "#FF8080", "#FF4D4D", "#E60000", "#990000"
        ]),
        ColorFamily(id: "green", name: "Green", shades: [
            "#E5F7E5", "#B3E6B3", "#80D480", "#4DC24D", "#2E9E2E", "#1B5E1B"
        ]),
        ColorFamily(id: "pink", name: "Pink", shades: [
            "#FFE5F0", "#FFB3D9", "#FF80C2", "#FF4DAB", "#E6007A", "#990052"
        ]),
        ColorFamily(id: "yellow", name: "Yellow", shades: [
            "#FFFBE5", "#FFF3B3", "#FFEB80", "#FFE24D", "#E6C200", "#997F00"
        ]),
        ColorFamily(id: "blue", name: "Blue", shades: [
            "#E5F0FF", "#B3D4FF", "#80B8FF", "#4D9CFF", "#0066E6", "#004299"
        ]),
        ColorFamily(id: "purple", name: "Purple", shades: [
            "#F3E5FF", "#D9B3FF", "#BF80FF", "#A54DFF", "#7A00E6", "#520099"
        ])
    ]
}

extension Color {
    init(hex: String) {
        let hexString = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var value: UInt64 = 0
        Scanner(string: hexString).scanHexInt64(&value)

        self.init(
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255
        )
    }
}
