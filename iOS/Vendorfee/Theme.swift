import SwiftUI

/// cash-green teller-machine mint on near-black
enum Theme {
    static let accent = Color(red: 0.1216, green: 0.4353, blue: 0.3608)
    static let accentSecondary = Color(red: 0.0549, green: 0.1804, blue: 0.1569)
    static let background = Color(red: 0.0510, green: 0.0824, blue: 0.0706)
    static let cardBackground = background.opacity(0.6)

    static let titleFont = Font.system(.title2, design: .rounded).weight(.bold)
    static let headlineFont = Font.system(.headline, design: .rounded)
    static let bodyFont = Font.system(.body, design: .rounded)
    static let captionFont = Font.system(.caption, design: .rounded)

    static let cornerRadius: CGFloat = 16
}
