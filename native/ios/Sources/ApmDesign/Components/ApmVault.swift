import SwiftUI

/// ItemIcon: a site's logo on its plate, a design-system icon, or the
/// item's first letter, in a rounded square (radius-icon, 22%).
public struct ApmItemIcon: View {
    public enum Source {
        case logo(Image, invertsInDark: Bool)
        case icon(String)
        case letter(String)
    }

    let source: Source
    let size: Double
    @Environment(\.apmTheme) private var theme

    public init(_ source: Source, size: Double = ApmTokens.itemIcon) {
        self.source = source; self.size = size
    }

    /// The letter shown when an item has no logo: its first letter or digit.
    public static func letter(for title: String) -> String {
        title.first(where: { $0.isLetter || $0.isNumber }).map { String($0).uppercased() } ?? "•"
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: size * 0.22, style: .continuous)
        // As the Passwords app draws them: a logo, icon or first letter on a
        // plain tile. Dark themes use black tiles; light ones white for logos
        // and grey for the rest.
        ZStack {
            switch source {
            case .logo(let image, let inverts):
                // Black in dark themes, with dark logos flipped so they stay visible.
                shape.fill(theme.isDark ? Color.black : Color.white)
                if inverts && theme.invertDarkLogos {
                    image.resizable().scaledToFit().padding(size * 0.1).colorInvert()
                } else {
                    image.resizable().scaledToFit().padding(size * 0.1)
                }
            case .icon(let name):
                shape.fill(theme.isDark ? AnyShapeStyle(Color.black) : AnyShapeStyle(LinearGradient(colors: [Color(white: 0.66), Color(white: 0.56)], startPoint: .top, endPoint: .bottom)))
                ApmIcon.image(name).font(.system(size: size * 0.45, weight: .regular)).foregroundStyle(.white)
            case .letter(let l):
                shape.fill(theme.isDark ? AnyShapeStyle(Color.black) : AnyShapeStyle(LinearGradient(colors: [Color(white: 0.66), Color(white: 0.56)], startPoint: .top, endPoint: .bottom)))
                Text(l).font(.system(size: size * 0.56, weight: .regular)).foregroundStyle(.white)
            }
        }
        .frame(width: size, height: size)
        .clipShape(shape)
        .accessibilityHidden(true)
    }
}

/// TotpCode: the current one-time code in two groups with the seconds left
/// on a ring. The ring and number turn warning in the last five seconds.
public struct ApmTotpCode: View {
    let code: String
    let period: Int
    let expiresAt: Date
    let large: Bool
    let ring: Bool
    @Environment(\.apmTheme) private var theme

    /// ring: false leaves the countdown out, for lists that put ApmTotpRing
    /// at the row's trailing edge.
    public init(code: String, period: Int = 30, expiresAt: Date, large: Bool = true, ring: Bool = true) {
        self.code = code; self.period = period; self.expiresAt = expiresAt; self.large = large; self.ring = ring
    }

    static func grouped(_ code: String) -> String {
        guard code.count >= 6 else { return code }
        let mid = code.index(code.startIndex, offsetBy: code.count / 2)
        return code[..<mid] + " " + code[mid...]
    }

    public var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { ctx in
            let p = theme.palette
            let left = max(0, Int(expiresAt.timeIntervalSince(ctx.date).rounded(.up)))
            HStack(spacing: ApmTokens.space3) {
                Text(Self.grouped(code))
                    .apmText(large ? .codeLarge : .code)
                    .monospacedDigit()
                    .foregroundStyle((left <= 5 ? p.warning : p.text).color)
                    .contentTransition(.numericText())
                if ring { ApmTotpRing(period: period, expiresAt: expiresAt) }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Code \(code.map(String.init).joined(separator: " ")), \(left) seconds left")
        }
    }
}

/// The seconds left on a one-time code, as a ring that drains, then refills
/// for the next code. Warning colour for the last five seconds.
public struct ApmTotpRing: View {
    let period: Int
    let expiresAt: Date
    @Environment(\.apmTheme) private var theme

    public init(period: Int = 30, expiresAt: Date) { self.period = period; self.expiresAt = expiresAt }

    public var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { ctx in
            let p = theme.palette
            let left = max(0, Int(expiresAt.timeIntervalSince(ctx.date).rounded(.up)))
            let tone = left <= 5 ? p.warning : p.textSecondary
            ZStack {
                Circle().stroke(p.fillActive.color, lineWidth: 2.5)
                Circle().trim(from: 0, to: Double(left) / Double(max(period, 1)))
                    .stroke(tone.color, style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(left >= period - 1 ? nil : .linear(duration: 1), value: left)
                Text("\(left)").apmText(.captionMedium).monospacedDigit().foregroundStyle(tone.color)
            }
            .frame(width: 28, height: 28)
            .accessibilityLabel("\(left) seconds left")
        }
    }
}

/// StrengthMeter: four bars, a word and the estimated bits.
public struct ApmStrengthMeter: View {
    let score: Int
    let bits: Int?

    @Environment(\.apmTheme) private var theme

    /// score is 0 (very weak) to 4 (strong), as pm reports it.
    public init(score: Int, bits: Int? = nil) { self.score = max(0, min(4, score)); self.bits = bits }

    static let words = ["Very weak", "Weak", "Fair", "Good", "Strong"]

    public var body: some View {
        let p = theme.palette
        let tone: ApmTone = score <= 1 ? .danger : score == 2 ? .warning : .success
        HStack(spacing: ApmTokens.space2) {
            HStack(spacing: 3) {
                ForEach(0..<4) { i in
                    Capsule().fill((i < max(score, 1) ? tone.ink(p) : p.fillActive).color).frame(width: 22, height: 4)
                }
            }
            Text(Self.words[score]).apmText(.subheadlineMedium).foregroundStyle(tone.ink(p).color)
            if let bits { Text("\(bits) bits").apmText(.subheadline).foregroundStyle(p.textSecondary.color) }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Strength: \(Self.words[score])" + (bits.map { ", \($0) bits" } ?? ""))
    }
}
