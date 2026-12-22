import AppKit
import SwiftUI

/// Cheeto brand palette: warm orange accent, dark ink, soft cream.
extension Color {
    /// Primary accent: buttons, links, selection.
    static let cheeto = Color(nsColor: NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            ? NSColor(srgbRed: 0xFF / 255, green: 0xA0 / 255, blue: 0x5A / 255, alpha: 1)
            : NSColor(srgbRed: 0xEC / 255, green: 0x6A / 255, blue: 0x1F / 255, alpha: 1)
    })
    /// Deep warm tone used for headings and strong UI.
    static let cheetoPlum = Color(red: 0x5A / 255, green: 0x2E / 255, blue: 0x16 / 255)
    /// Warm cream used for the waveform and soft fills.
    static let cheetoCream = Color(red: 0xFF / 255, green: 0xF6 / 255, blue: 0xEC / 255)
    /// Amber highlight.
    static let cheetoAmber = Color(red: 0xFF / 255, green: 0xB2 / 255, blue: 0x6B / 255)
    /// Peach tint for subtle backgrounds.
    static let cheetoBlush = Color(red: 0xFD / 255, green: 0xE9 / 255, blue: 0xD8 / 255)
}

extension LinearGradient {
    /// Waveform fill.
    /// Solid warm cream for the live waveform (kept as a gradient type for call sites).
    static let cheetoWave = LinearGradient(
        colors: [Color(red: 1, green: 0xF6 / 255.0, blue: 0xEC / 255.0), Color(red: 1, green: 0xF6 / 255.0, blue: 0xEC / 255.0)],
        startPoint: .top,
        endPoint: .bottom
    )
}
