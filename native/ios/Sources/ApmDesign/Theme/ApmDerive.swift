import Foundation

/// The nine colours a person picks for a custom theme, as in themes.js KEYS.
public struct ApmThemeInputs: Codable, Equatable, Sendable {
    public var bg, s2, s3, s4, b1, t1, t2, accent: String

    public init(bg: String, s2: String, s3: String, s4: String, b1: String, t1: String, t2: String, accent: String) {
        self.bg = bg; self.s2 = s2; self.s3 = s3; self.s4 = s4; self.b1 = b1
        self.t1 = t1; self.t2 = t2; self.accent = accent
    }
}

/// Swift port of tokensFor() in design-system/themes.js. It must produce the
/// same hex strings: native/golden/themes.json is the test.
public enum ApmDerive {
    typealias RGB = [Double]

    static func rgb(_ hex: String) -> RGB {
        var c = hex.replacingOccurrences(of: "#", with: "")
        if c.count == 3 { c = c.map { "\($0)\($0)" }.joined() }
        let v = Int(c, radix: 16) ?? 0
        return [Double((v >> 16) & 255), Double((v >> 8) & 255), Double(v & 255)]
    }

    /// JavaScript's Math.round: halves round up, also for negatives.
    static func jsRound(_ v: Double) -> Int { Int((v + 0.5).rounded(.down)) }

    static func hex(_ c: RGB) -> String {
        "#" + c.map { String(format: "%02x", jsRound(max(0, min(255, $0)))) }.joined()
    }

    static func mix(_ a: String, _ b: String, _ t: Double) -> String {
        let x = rgb(a), y = rgb(b)
        return hex(zip(x, y).map { $0 + ($1 - $0) * t })
    }

    static func lum(_ c: String) -> Double {
        let f: (Double) -> Double = { v in
            let s = v / 255
            return s <= 0.03928 ? s / 12.92 : pow((s + 0.055) / 1.055, 2.4)
        }
        let v = rgb(c).map(f)
        return 0.2126 * v[0] + 0.7152 * v[1] + 0.0722 * v[2]
    }

    static func contrast(_ a: String, _ b: String) -> Double {
        let x = lum(a), y = lum(b)
        return (max(x, y) + 0.05) / (min(x, y) + 0.05)
    }

    static func readable(_ fg: String, _ bg: String, _ minimum: Double) -> String {
        var c = fg
        var i = 0
        let toward = lum(bg) > 0.4 ? "#000000" : "#ffffff"
        while contrast(c, bg) < minimum && i < 20 {
            c = mix(c, toward, 0.08)
            i += 1
        }
        return c
    }

    /// The CSS custom properties tokensFor() sets, keyed without "--".
    public static func vars(_ c: ApmThemeInputs) -> (vars: [String: String], isDark: Bool) {
        let dark = lum(c.bg) < 0.4
        let st = dark
            ? (success: "#3ecf8e", warning: "#f2b441", danger: "#ff6b78")
            : (success: "#157347", warning: "#955500", danger: "#cc2338")
        let text = c.t1
        let accent = readable(c.accent, c.s3, 4.5)
        let v: [String: String] = [
            "bg": c.bg, "bg-subtle": c.s2, "surface": c.s3,
            "fill": c.s4, "fill-hover": mix(c.s4, text, dark ? 0.05 : 0.035), "fill-active": mix(c.s4, text, dark ? 0.1 : 0.07),
            "border": c.b1, "border-strong": mix(c.b1, text, dark ? 0.1 : 0.12), "border-hover": mix(c.b1, text, dark ? 0.2 : 0.24),
            "text": text, "text-secondary": readable(c.t2, c.s4, 4.5), "text-tertiary": readable(mix(c.t2, c.bg, 0.18), c.s4, 4.5), "text-disabled": mix(c.t2, c.bg, 0.55),
            "primary": text, "primary-hover": mix(text, c.bg, 0.14), "on-primary": c.bg,
            "accent": accent, "accent-hover": mix(accent, text, 0.2), "accent-soft": mix(c.accent, c.bg, dark ? 0.84 : 0.9),
            "on-accent": contrast("#ffffff", accent) >= 4.5 ? "#ffffff" : c.bg,
            "success": readable(st.success, c.s3, 4.5), "success-soft": mix(st.success, c.bg, dark ? 0.84 : 0.9),
            "warning": readable(st.warning, c.s3, 4.5), "warning-soft": mix(st.warning, c.bg, dark ? 0.86 : 0.88),
            "danger": readable(st.danger, c.s3, 4.5), "danger-soft": mix(st.danger, c.bg, dark ? 0.84 : 0.9),
            "on-danger": dark ? c.bg : "#ffffff",
        ]
        return (v, dark)
    }

    /// A full palette: the derived colours over the matching base theme.
    public static func palette(_ c: ApmThemeInputs) -> (palette: ApmPalette, isDark: Bool) {
        let (v, dark) = vars(c)
        var p = dark ? ApmTokens.dark : ApmTokens.light
        let set: [String: WritableKeyPath<ApmPalette, ApmRGBA>] = [
            "bg": \.bg, "bg-subtle": \.bgSubtle, "surface": \.surface, "fill": \.fill, "fill-hover": \.fillHover, "fill-active": \.fillActive,
            "border": \.border, "border-strong": \.borderStrong, "border-hover": \.borderHover,
            "text": \.text, "text-secondary": \.textSecondary, "text-tertiary": \.textTertiary, "text-disabled": \.textDisabled,
            "primary": \.primary, "primary-hover": \.primaryHover, "on-primary": \.onPrimary,
            "accent": \.accent, "accent-hover": \.accentHover, "accent-soft": \.accentSoft, "on-accent": \.onAccent,
            "success": \.success, "success-soft": \.successSoft, "warning": \.warning, "warning-soft": \.warningSoft,
            "danger": \.danger, "danger-soft": \.dangerSoft, "on-danger": \.onDanger,
        ]
        for (k, path) in set { if let h = v[k] { let c = rgb(h); p[keyPath: path] = ApmRGBA(c[0], c[1], c[2], 1) } }
        p.focus = p.accent
        return (p, dark)
    }
}
