import SwiftUI

/// A theme in miniature, for picking one in Settings, Appearance (desktop's
/// Mini): its page with two lines of text, its primary and its accent. With
/// `split`, the right half shows a second theme, as System shows Light and
/// Dark side by side.
public struct ApmThemeSwatch: View {
    let palette: ApmPalette
    let split: ApmPalette?
    @Environment(\.apmTheme) private var theme

    public init(_ palette: ApmPalette, split: ApmPalette? = nil) {
        self.palette = palette; self.split = split
    }

    private static let size = CGSize(width: 44, height: 32)

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: ApmTokens.radiusSm, style: .continuous)
        mini(palette)
            .overlay {
                if let split {
                    mini(split).mask(alignment: .trailing) { Rectangle().frame(width: Self.size.width / 2) }
                }
            }
            .clipShape(shape)
            .overlay(shape.strokeBorder(theme.palette.borderStrong.color, lineWidth: 1))
            .accessibilityHidden(true)
    }

    private func mini(_ p: ApmPalette) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Capsule().fill(p.text.color).frame(width: 20, height: 3)
            Capsule().fill(p.textSecondary.color).frame(width: 14, height: 3)
            Spacer(minLength: 0)
            HStack(spacing: 3) {
                Capsule().fill(p.primary.color).frame(width: 14, height: 6)
                Circle().fill(p.accent.color).frame(width: 6, height: 6)
            }
        }
        .padding(6)
        .frame(width: Self.size.width, height: Self.size.height, alignment: .topLeading)
        .background(p.bg.color)
    }
}
