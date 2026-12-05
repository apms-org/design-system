import SwiftUI

public enum ApmButtonVariant: Sendable { case primary, secondary, ghost, danger }
public enum ApmButtonSize: Sendable { case regular, large }

/// Button (bundle.js Button) at phone sizes: 44 pt regular, 50 pt large.
/// Large is the one full-width action at the bottom of a sheet or screen.
public struct ApmButtonStyle: ButtonStyle {
    let variant: ApmButtonVariant
    let size: ApmButtonSize
    let fullWidth: Bool
    @Environment(\.apmTheme) private var theme
    @Environment(\.isEnabled) private var enabled

    public init(_ variant: ApmButtonVariant = .primary, size: ApmButtonSize = .regular, fullWidth: Bool = false) {
        self.variant = variant; self.size = size; self.fullWidth = fullWidth
    }

    public func makeBody(configuration: Configuration) -> some View {
        let p = theme.palette
        let (fg, bg, stroke): (ApmRGBA, ApmRGBA?, ApmRGBA?) = {
            if !enabled { return (p.textDisabled, variant == .ghost ? nil : p.fill, nil) }
            switch variant {
            case .primary: return (p.onPrimary, configuration.isPressed ? p.primaryHover : p.primary, nil)
            case .secondary: return (p.text, configuration.isPressed ? p.fillHover : p.surface, p.borderStrong)
            case .ghost: return (p.text, configuration.isPressed ? p.fillHover : nil, nil)
            case .danger: return (p.onDanger, p.danger, nil)
            }
        }()
        let shape = RoundedRectangle(cornerRadius: ApmTokens.radiusLg, style: .continuous)
        configuration.label
            .apmText(.headline)
            .lineLimit(1)
            .foregroundStyle(fg.color)
            .padding(.horizontal, ApmTokens.space4)
            .frame(maxWidth: fullWidth ? .infinity : nil, minHeight: size == .large ? ApmTokens.controlLg : ApmTokens.control)
            .background { if let bg { shape.fill(bg.color) } }
            .overlay { if let stroke { shape.strokeBorder(stroke.color, lineWidth: 1) } }
            .contentShape(shape)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .opacity(variant == .danger && configuration.isPressed ? 0.85 : 1)
            .animation(.spring(duration: 0.2), value: configuration.isPressed)
    }
}

public struct ApmButton: View {
    let title: String
    let icon: String?
    let variant: ApmButtonVariant
    let size: ApmButtonSize
    let fullWidth: Bool
    let isLoading: Bool
    let action: () -> Void

    /// icon is a design-system icon name (ApmIcon).
    public init(_ title: String, icon: String? = nil, variant: ApmButtonVariant = .primary, size: ApmButtonSize = .regular,
                fullWidth: Bool = false, isLoading: Bool = false, action: @escaping () -> Void) {
        self.title = title; self.icon = icon; self.variant = variant; self.size = size
        self.fullWidth = fullWidth; self.isLoading = isLoading; self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: ApmTokens.space2) {
                if isLoading {
                    ProgressView().controlSize(.small).tint(.primary)
                } else if let icon {
                    ApmIcon.image(icon).imageScale(.medium)
                }
                Text(title)
            }
        }
        .buttonStyle(ApmButtonStyle(variant, size: size, fullWidth: fullWidth))
        .disabled(isLoading)
        .accessibilityLabel(title)
    }
}

/// IconButton: a glyph with a full 44 pt hit area. label is read by VoiceOver.
public struct ApmIconButton: View {
    let icon: String
    let label: String
    let filled: Bool
    let action: () -> Void
    @Environment(\.apmTheme) private var theme
    // The glyph follows Dynamic Type, so its box does too.
    @ScaledMetric(relativeTo: .body) private var plainBox: CGFloat = 28
    @ScaledMetric(relativeTo: .body) private var filledBox: CGFloat = 36

    public init(_ icon: String, label: String, filled: Bool = false, action: @escaping () -> Void) {
        self.icon = icon; self.label = label; self.filled = filled; self.action = action
    }

    public var body: some View {
        Button(action: action) {
            ApmIcon.image(icon)
                .font(.system(.body, weight: .semibold))
                .foregroundStyle(theme.palette.text.color)
                .frame(width: filled ? filledBox : plainBox, height: filled ? filledBox : plainBox)
                .background { if filled { Circle().fill(theme.palette.fill.color) } }
                .frame(minWidth: ApmTokens.touchMin, minHeight: ApmTokens.touchMin)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}
