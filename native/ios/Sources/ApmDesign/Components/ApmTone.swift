import SwiftUI

/// Status tones, as on desktop (Badge tone). A tone always comes with an
/// icon or a word, never colour alone.
public enum ApmTone: Sendable {
    case neutral, accent, success, warning, danger

    public func ink(_ p: ApmPalette) -> ApmRGBA {
        switch self {
        case .neutral: p.textSecondary
        case .accent: p.accent
        case .success: p.success
        case .warning: p.warning
        case .danger: p.danger
        }
    }

    public func soft(_ p: ApmPalette) -> ApmRGBA {
        switch self {
        case .neutral: p.fill
        case .accent: p.accentSoft
        case .success: p.successSoft
        case .warning: p.warningSoft
        case .danger: p.dangerSoft
        }
    }
}

/// Badge: a short status word on a soft capsule.
public struct ApmBadge: View {
    let text: String
    let tone: ApmTone
    let icon: String?
    @Environment(\.apmTheme) private var theme

    public init(_ text: String, tone: ApmTone = .neutral, icon: String? = nil) {
        self.text = text; self.tone = tone; self.icon = icon
    }

    public var body: some View {
        let p = theme.palette
        HStack(spacing: 4) {
            if let icon { ApmIcon.image(icon).imageScale(.small) }
            Text(text)
        }
        .apmText(.captionMedium)
        .foregroundStyle(tone.ink(p).color)
        .padding(.horizontal, 8)
        .padding(.vertical, 3)
        .background(tone.soft(p).color, in: Capsule())
    }
}

/// Callout: a tinted note with an optional action, for something the
/// person should act on (a weak password, an unverified email).
public struct ApmCallout: View {
    let title: String
    let message: String?
    let tone: ApmTone
    let actionTitle: String?
    let action: (() -> Void)?
    @Environment(\.apmTheme) private var theme

    public init(_ title: String, message: String? = nil, tone: ApmTone = .warning, actionTitle: String? = nil, action: (() -> Void)? = nil) {
        self.title = title; self.message = message; self.tone = tone; self.actionTitle = actionTitle; self.action = action
    }

    private var icon: String {
        switch tone {
        case .danger: "circle-alert"
        case .warning: "triangle-alert"
        case .success: "circle-check"
        default: "info"
        }
    }

    public var body: some View {
        let p = theme.palette
        VStack(alignment: .leading, spacing: ApmTokens.space3) {
            HStack(alignment: .firstTextBaseline, spacing: ApmTokens.space3) {
                ApmIcon.image(icon).foregroundStyle(tone.ink(p).color).accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).apmText(.headline).foregroundStyle(p.text.color)
                    if let message { Text(message).apmText(.callout).foregroundStyle(p.textSecondary.color) }
                }
            }
            if let actionTitle, let action {
                ApmButton(actionTitle, variant: .secondary, action: action)
            }
        }
        .padding(ApmTokens.space4)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tone.soft(p).color, in: RoundedRectangle(cornerRadius: ApmTokens.radiusLg, style: .continuous))
        .accessibilityElement(children: .contain)
    }
}

/// EmptyState: what goes here and how to add the first one.
public struct ApmEmptyState: View {
    let icon: String
    let title: String
    let message: String
    let actionTitle: String?
    let action: (() -> Void)?
    @Environment(\.apmTheme) private var theme

    public init(_ title: String, icon: String, message: String, actionTitle: String? = nil, action: (() -> Void)? = nil) {
        self.title = title; self.icon = icon; self.message = message; self.actionTitle = actionTitle; self.action = action
    }

    public var body: some View {
        let p = theme.palette
        VStack(spacing: ApmTokens.space3) {
            ApmIcon.image(icon).font(.system(.title, weight: .regular)).foregroundStyle(p.textTertiary.color)
                .accessibilityHidden(true)
            Text(title).apmText(.title3).foregroundStyle(p.text.color)
            Text(message).apmText(.callout).foregroundStyle(p.textSecondary.color).multilineTextAlignment(.center)
            if let actionTitle, let action {
                ApmButton(actionTitle, icon: "plus", action: action).padding(.top, ApmTokens.space2)
            }
        }
        .padding(ApmTokens.space8)
        .frame(maxWidth: .infinity)
    }
}
