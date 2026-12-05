import SwiftUI

/// What the person picked in Settings, Appearance: follow the iPhone, a
/// preset from themes.js, or their own colours.
public enum ApmThemeChoice: Equatable, Sendable {
    case system
    case preset(String)
    case custom(ApmThemeInputs)
}

/// The resolved colours every component reads from the environment.
public struct ApmTheme: Equatable, Sendable {
    public var palette: ApmPalette
    public var isDark: Bool

    public static let light = ApmTheme(palette: ApmTokens.light, isDark: false)
    public static let dark = ApmTheme(palette: ApmTokens.dark, isDark: true)

    /// Dark-ink logos are inverted on dark grounds so they stay visible.
    public var invertDarkLogos: Bool { isDark ? ApmTokens.invertDarkLogosDark : ApmTokens.invertDarkLogosLight }

    public static func resolve(_ choice: ApmThemeChoice, systemDark: Bool) -> ApmTheme {
        switch choice {
        case .system:
            return systemDark ? .dark : .light
        case .preset(let id):
            guard let p = ApmTokens.presets.first(where: { $0.id == id }) else { return systemDark ? .dark : .light }
            return ApmTheme(palette: p.palette, isDark: p.isDark)
        case .custom(let inputs):
            let (p, dark) = ApmDerive.palette(inputs)
            return ApmTheme(palette: p, isDark: dark)
        }
    }
}

extension ApmRGBA {
    public var color: Color { Color(.sRGB, red: r / 255, green: g / 255, blue: b / 255, opacity: a) }
}

private struct ApmThemeKey: EnvironmentKey {
    static let defaultValue = ApmTheme.light
}

extension EnvironmentValues {
    public var apmTheme: ApmTheme {
        get { self[ApmThemeKey.self] }
        set { self[ApmThemeKey.self] = newValue }
    }
}

/// Applies a theme choice to a whole screen tree: resolves it against the
/// iPhone's appearance, sets the colour scheme so system controls and Liquid
/// Glass match, and tints controls with the theme's primary.
struct ApmThemeRoot: ViewModifier {
    let choice: ApmThemeChoice
    @Environment(\.colorScheme) private var scheme

    func body(content: Content) -> some View {
        let theme = ApmTheme.resolve(choice, systemDark: scheme == .dark)
        content
            .environment(\.apmTheme, theme)
            .tint(theme.palette.primary.color)
            .preferredColorScheme(choice == .system ? nil : (theme.isDark ? .dark : .light))
    }
}

extension View {
    public func apmTheme(_ choice: ApmThemeChoice) -> some View { modifier(ApmThemeRoot(choice: choice)) }
}
