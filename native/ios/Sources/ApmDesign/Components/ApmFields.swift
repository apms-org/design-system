import SwiftUI

/// A field on a grouped screen (an item's details), as in the iPhone's
/// Passwords app: the label on the left, the value on the right in secondary
/// text. A value that won't fit on one line (an address, a long link) stacks
/// under its label instead, and so does anything in SF Mono (a revealed key),
/// since long tokens are hard to compare right-aligned. `masked` shows dots in
/// place of a secret. The row draws no background or padding: put it in a
/// grouped List row.
public struct ApmFieldRow<Accessory: View>: View {
    let label: String
    let value: String
    let masked: Bool
    let mono: Bool
    let accessory: Accessory
    @Environment(\.apmTheme) private var theme

    public init(_ label: String, value: String, masked: Bool = false, mono: Bool = false, @ViewBuilder accessory: () -> Accessory) {
        self.label = label; self.value = value; self.masked = masked; self.mono = mono; self.accessory = accessory()
    }

    public static var dots: String { String(repeating: "\u{2022}", count: 12) }

    public var body: some View {
        Group {
            if mono && !masked || value.contains("\n") {
                stacked
            } else {
                ViewThatFits(in: .horizontal) { inline; stacked }
            }
        }
        .accessibilityElement(children: .combine)
    }

    private var inline: some View {
        HStack(alignment: .firstTextBaseline, spacing: ApmTokens.space2) {
            labelText.fixedSize()
            Spacer(minLength: ApmTokens.space3)
            valueText.lineLimit(1).fixedSize()
            accessory
        }
    }

    private var stacked: some View {
        VStack(alignment: .leading, spacing: 2) {
            if !label.isEmpty { labelText }
            HStack(alignment: .firstTextBaseline, spacing: ApmTokens.space2) {
                valueText.frame(maxWidth: .infinity, alignment: .leading)
                accessory
            }
        }
    }

    private var labelText: some View {
        Text(label).apmText(.body).foregroundStyle(theme.palette.text.color)
    }

    @ViewBuilder private var valueText: some View {
        let p = theme.palette
        if masked {
            Text(Self.dots).apmText(.body).foregroundStyle(p.textSecondary.color).accessibilityLabel("Hidden")
        } else if mono {
            Text(ApmColorized.text(value, palette: p, base: p.textSecondary))
                .apmText(.code).privacySensitive().contentTransition(.opacity)
        } else {
            Text(value).apmText(.body).monospacedDigit().foregroundStyle(p.textSecondary.color)
        }
    }
}

extension ApmFieldRow where Accessory == EmptyView {
    public init(_ label: String, value: String, masked: Bool = false, mono: Bool = false) {
        self.init(label, value: value, masked: masked, mono: mono) { EmptyView() }
    }
}

/// A secret with digits in accent and symbols in warning, so look-alikes
/// (0 and O, 1 and l) stand apart. The desktop app's Colorized.
public enum ApmColorized {
    public static func text(_ value: String, palette p: ApmPalette, base: ApmRGBA) -> AttributedString {
        var out = AttributedString()
        for c in value {
            var a = AttributedString(String(c))
            a.foregroundColor = tint(c, palette: p, base: base).color
            out += a
        }
        return out
    }

    static func tint(_ c: Character, palette p: ApmPalette, base: ApmRGBA) -> ApmRGBA {
        if c.isASCII && c.isNumber { return p.accent }
        if c.isWhitespace || (c.isASCII && c.isLetter) { return base }
        return p.warning
    }
}

/// A value one character per cell, large and numbered, for reading it across
/// the room or typing it on another device: 1Password's Show in Large Type,
/// coloured like ApmColorized.
public struct ApmLargeType: View {
    let value: String
    @ScaledMetric(relativeTo: .largeTitle) private var glyph: CGFloat = 44
    @Environment(\.apmTheme) private var theme

    public init(_ value: String) { self.value = value }

    private let columns = 5

    public var body: some View {
        let p = theme.palette
        let chars = Array(value)
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 0), count: columns), spacing: 0) {
            ForEach(chars.indices, id: \.self) { i in
                let c = chars[i]
                VStack(spacing: ApmTokens.space1) {
                    Text(c == " " ? "\u{2423}" : String(c))
                        .font(.system(size: glyph))
                        .foregroundStyle(ApmColorized.tint(c, palette: p, base: p.text).color)
                        .lineLimit(1).minimumScaleFactor(0.5)
                    Text("\(i + 1)").apmText(.caption).foregroundStyle(p.textTertiary.color)
                }
                .frame(maxWidth: .infinity, minHeight: glyph * 2)
                .background(((i / columns + i % columns) % 2 == 0 ? p.surface : p.fill).color)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(Text("\(i + 1), \(Text(String(c)).speechSpellsOutCharacters())"))
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: ApmTokens.radiusXl, style: .continuous))
        .privacySensitive()
    }
}

/// A text input with its label above it, for forms (new and edit item,
/// account sign-in). 44 pt tall, the design system's field border.
public struct ApmTextField: View {
    let label: String
    let prompt: String
    @Binding var text: String
    let secure: Bool
    let mono: Bool
    let contentType: UITextContentType?
    @State private var revealed = false
    @FocusState private var focused: Bool
    @Environment(\.apmTheme) private var theme

    public init(_ label: String, text: Binding<String>, prompt: String = "", secure: Bool = false, mono: Bool = false, contentType: UITextContentType? = nil) {
        self.label = label; _text = text; self.prompt = prompt; self.secure = secure; self.mono = mono; self.contentType = contentType
    }

    public var body: some View {
        let p = theme.palette
        let shape = RoundedRectangle(cornerRadius: ApmTokens.radiusLg, style: .continuous)
        VStack(alignment: .leading, spacing: ApmTokens.space2) {
            Text(label).apmText(.subheadlineMedium).foregroundStyle(p.textSecondary.color)
            HStack(spacing: 0) {
                Group {
                    if secure && !revealed {
                        SecureField(label, text: $text, prompt: Text(prompt).foregroundStyle(p.textTertiary.color))
                    } else {
                        TextField(label, text: $text, prompt: Text(prompt).foregroundStyle(p.textTertiary.color))
                    }
                }
                .focused($focused)
                .apmText(mono ? .code : .body)
                .foregroundStyle(p.text.color)
                .textContentType(contentType)
                .textInputAutocapitalization(secure || mono ? .never : nil)
                .autocorrectionDisabled(secure || mono)
                .padding(.leading, ApmTokens.space3)
                .frame(maxWidth: .infinity, minHeight: ApmTokens.control)
                if secure {
                    ApmIconButton(revealed ? "eye-off" : "eye", label: revealed ? "Hide password" : "Show password") { revealed.toggle() }
                }
            }
            .background(p.surface.color, in: shape)
            .overlay(shape.strokeBorder((focused ? p.focus : p.borderStrong).color, lineWidth: focused ? 1.5 : 1))
            .animation(.easeOut(duration: 0.15), value: focused)
        }
    }
}

/// Glyph: a field's icon on a small rounded tile, leading an edit row the way
/// iOS Settings leads its rows. Neutral, or accent for an action row.
public struct ApmGlyph: View {
    let icon: String
    let accent: Bool
    @Environment(\.apmTheme) private var theme

    /// icon is a design-system icon name (ApmIcon).
    public init(_ icon: String, accent: Bool = false) { self.icon = icon; self.accent = accent }

    public var body: some View {
        let p = theme.palette
        ApmIcon.image(icon)
            .font(.system(size: 15, weight: .medium))
            .foregroundStyle((accent ? p.accent : p.textSecondary).color)
            .frame(width: 30, height: 30)
            .background((accent ? p.accentSoft : p.fillActive).color, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            .accessibilityHidden(true)
    }
}

/// EditRow: one editable field in a grouped list: its glyph, its label small
/// above the input, and an optional control at the end (a generator, a
/// visibility toggle). The row separator starts at the label, past the glyph.
public struct ApmEditRow<Input: View, Trailing: View>: View {
    let label: String?
    let icon: String
    let input: Input
    let trailing: Trailing
    @Environment(\.apmTheme) private var theme

    public init(_ label: String?, icon: String, @ViewBuilder input: () -> Input, @ViewBuilder trailing: () -> Trailing) {
        self.label = label; self.icon = icon; self.input = input(); self.trailing = trailing()
    }

    public var body: some View {
        HStack(spacing: ApmTokens.space3) {
            ApmGlyph(icon)
            VStack(alignment: .leading, spacing: 1) {
                if let label { Text(label).apmText(.subheadline).foregroundStyle(theme.palette.textSecondary.color) }
                input
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .alignmentGuide(.listRowSeparatorLeading) { $0[.leading] }
            trailing
        }
        .padding(.vertical, 2)
    }
}

extension ApmEditRow where Trailing == EmptyView {
    public init(_ label: String?, icon: String, @ViewBuilder input: () -> Input) {
        self.init(label, icon: icon, input: input) { EmptyView() }
    }
}
