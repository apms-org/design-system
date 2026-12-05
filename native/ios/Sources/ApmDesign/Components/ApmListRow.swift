import SwiftUI

/// A row of an APM grouped List, as in iOS Settings: an optional glyph, the
/// title, then a short value in secondary text ("15 min", "On"). Put it in a
/// NavigationLink to open a page; the List draws the chevron. The row
/// separator starts at the title, past the glyph.
public struct ApmListRow: View {
    let title: String
    let icon: String?
    let value: String?
    @Environment(\.apmTheme) private var theme

    /// icon is a design-system icon name (ApmIcon).
    public init(_ title: String, icon: String? = nil, value: String? = nil) {
        self.title = title; self.icon = icon; self.value = value
    }

    public var body: some View {
        let p = theme.palette
        HStack(spacing: ApmTokens.space3) {
            if let icon { ApmGlyph(icon) }
            Text(title).apmText(.body).foregroundStyle(p.text.color)
                .frame(maxWidth: .infinity, alignment: .leading)
                .alignmentGuide(.listRowSeparatorLeading) { $0[.leading] }
            if let value {
                Text(value).apmText(.body).foregroundStyle(p.textSecondary.color).lineLimit(1).fixedSize()
            }
        }
        .accessibilityElement(children: .combine)
    }
}

/// A switch row of an APM grouped List: the title, an optional line under
/// it, and APM's own switch (ApmSwitch) at the end. ApmToggleRow is the same
/// row for an ApmGroup.
public struct ApmListToggle: View {
    let title: String
    let subtitle: String?
    let icon: String?
    @Binding var isOn: Bool
    @Environment(\.apmTheme) private var theme
    @Environment(\.isEnabled) private var enabled

    public init(_ title: String, subtitle: String? = nil, icon: String? = nil, isOn: Binding<Bool>) {
        self.title = title; self.subtitle = subtitle; self.icon = icon; _isOn = isOn
    }

    public var body: some View {
        let p = theme.palette
        HStack(spacing: ApmTokens.space3) {
            if let icon { ApmGlyph(icon) }
            VStack(alignment: .leading, spacing: 2) {
                Text(title).apmText(.body).foregroundStyle((enabled ? p.text : p.textDisabled).color)
                if let subtitle { Text(subtitle).apmText(.subheadline).foregroundStyle(p.textSecondary.color) }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .alignmentGuide(.listRowSeparatorLeading) { $0[.leading] }
            ApmSwitch(isOn: $isOn, label: title).fixedSize()
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityValue(isOn ? "On" : "Off")
        .accessibilityHint(subtitle ?? "")
        .accessibilityAddTraits(.isToggle)
        .accessibilityAction { if enabled { isOn.toggle() } }
    }
}
