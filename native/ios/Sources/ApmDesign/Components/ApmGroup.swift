import SwiftUI

/// A grouped list section on a phone: an optional header, rows on surface
/// inside a hairline border (FieldGroup on desktop), and an optional footer
/// that explains the rows. Rows are separated by an inset divider.
public struct ApmGroup<Content: View>: View {
    let header: String?
    let footer: String?
    let content: Content
    @Environment(\.apmTheme) private var theme

    public init(_ header: String? = nil, footer: String? = nil, @ViewBuilder content: () -> Content) {
        self.header = header; self.footer = footer; self.content = content()
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: ApmTokens.radiusLg, style: .continuous)
        VStack(alignment: .leading, spacing: ApmTokens.space2) {
            if let header {
                Text(header)
                    .apmText(.footnote)
                    .textCase(.uppercase)
                    .tracking(0.4)
                    .foregroundStyle(theme.palette.textTertiary.color)
                    .padding(.horizontal, ApmTokens.space4)
                    .accessibilityAddTraits(.isHeader)
            }
            VStack(spacing: 0) {
                Group(subviews: content) { rows in
                    ForEach(Array(rows.enumerated()), id: \.offset) { i, row in
                        if i > 0 { Divider().overlay(theme.palette.border.color).padding(.leading, ApmTokens.space4) }
                        row
                    }
                }
            }
            .background(theme.palette.surface.color, in: shape)
            .overlay(shape.strokeBorder(theme.palette.border.color, lineWidth: 1))
            .clipShape(shape)
            if let footer {
                Text(footer)
                    .apmText(.footnote)
                    .foregroundStyle(theme.palette.textSecondary.color)
                    .padding(.horizontal, ApmTokens.space4)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

/// What sits at the end of a row.
public enum ApmRowAccessory {
    case none
    case chevron
    case value(String)
    case valueChevron(String)
    case check(Bool)
}

/// One row (SettingRow / ItemRow on desktop): an optional icon tile, a title,
/// an optional subtitle under it, and an accessory or trailing view. At
/// least 44 pt tall; grows with Dynamic Type.
public struct ApmRow<Trailing: View>: View {
    let title: String
    let subtitle: String?
    let icon: String?
    let tone: ApmTone?
    let accessory: ApmRowAccessory
    let trailing: Trailing
    @Environment(\.apmTheme) private var theme
    @Environment(\.dynamicTypeSize) private var typeSize

    public init(_ title: String, subtitle: String? = nil, icon: String? = nil, tone: ApmTone? = nil,
                accessory: ApmRowAccessory = .none, @ViewBuilder trailing: () -> Trailing) {
        self.title = title; self.subtitle = subtitle; self.icon = icon; self.tone = tone
        self.accessory = accessory; self.trailing = trailing()
    }

    public var body: some View {
        let p = theme.palette
        let stack = typeSize.isAccessibilitySize
        let layout = stack ? AnyLayout(VStackLayout(alignment: .leading, spacing: ApmTokens.space2)) : AnyLayout(HStackLayout(spacing: ApmTokens.space3))
        HStack(spacing: ApmTokens.space3) {
            if let icon {
                ApmIcon.image(icon)
                    .font(.system(.subheadline, weight: .semibold))
                    .foregroundStyle((tone.map { $0.ink(p) } ?? p.textSecondary).color)
                    .frame(width: 30, height: 30)
                    .background((tone.map { $0.soft(p) } ?? p.fill).color, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .accessibilityHidden(true)
            }
            layout {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).apmText(.body).foregroundStyle(p.text.color)
                    if let subtitle {
                        Text(subtitle).apmText(.subheadline).foregroundStyle(p.textSecondary.color)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                HStack(spacing: ApmTokens.space2) {
                    trailing
                    accessoryView(p)
                }
            }
        }
        .padding(.horizontal, ApmTokens.space4)
        .padding(.vertical, 10)
        .frame(minHeight: ApmTokens.rowMin)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder private func accessoryView(_ p: ApmPalette) -> some View {
        switch accessory {
        case .none: EmptyView()
        case .chevron: chevron(p)
        case .value(let v): Text(v).apmText(.body).foregroundStyle(p.textSecondary.color)
        case .valueChevron(let v):
            Text(v).apmText(.body).foregroundStyle(p.textSecondary.color)
            chevron(p)
        case .check(let on):
            Image(systemName: "checkmark").font(.system(.body, weight: .semibold))
                .foregroundStyle(p.primary.color).opacity(on ? 1 : 0)
                .accessibilityAddTraits(on ? .isSelected : [])
        }
    }

    private func chevron(_ p: ApmPalette) -> some View {
        Image(systemName: "chevron.right").font(.system(.footnote, weight: .semibold))
            .foregroundStyle(p.textTertiary.color).accessibilityHidden(true)
    }
}

extension ApmRow where Trailing == EmptyView {
    public init(_ title: String, subtitle: String? = nil, icon: String? = nil, tone: ApmTone? = nil, accessory: ApmRowAccessory = .none) {
        self.init(title, subtitle: subtitle, icon: icon, tone: tone, accessory: accessory) { EmptyView() }
    }
}

/// A row that switches something on or off.
public struct ApmToggleRow: View {
    let title: String
    let subtitle: String?
    let icon: String?
    @Binding var isOn: Bool

    public init(_ title: String, subtitle: String? = nil, icon: String? = nil, isOn: Binding<Bool>) {
        self.title = title; self.subtitle = subtitle; self.icon = icon; _isOn = isOn
    }

    public var body: some View {
        ApmRow(title, subtitle: subtitle, icon: icon) { ApmSwitch(isOn: $isOn, label: title).fixedSize() }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(title)
            .accessibilityValue(isOn ? "On" : "Off")
            .accessibilityAddTraits(.isButton)
            .accessibilityAction { isOn.toggle() }
    }
}

/// Tapping a row: the row highlights with fill-hover while pressed.
public struct ApmRowButtonStyle: ButtonStyle {
    @Environment(\.apmTheme) private var theme
    public init() {}
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? theme.palette.fillHover.color : .clear)
    }
}

/// A screen of grouped rows: the bg-subtle ground, the side gutter and the
/// gap between groups, with the large title in the navigation bar.
public struct ApmScreen<Content: View>: View {
    let content: Content
    @Environment(\.apmTheme) private var theme

    public init(@ViewBuilder content: () -> Content) { self.content = content() }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: ApmTokens.groupGap) { content }
                .padding(.horizontal, ApmTokens.gutter)
                .padding(.vertical, ApmTokens.space4)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(theme.palette.bgSubtle.color.ignoresSafeArea())
    }
}

/// iOS's inset-grouped List on APM's grouped colours (tokens.json
/// phone.grouped): the page one step back from borderless cards.
struct ApmGroupedList: ViewModifier {
    @Environment(\.apmTheme) private var theme

    func body(content: Content) -> some View {
        content
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(theme.groupedBackground.color.ignoresSafeArea())
    }
}

/// The card colour and hairlines for rows of an APM grouped List.
struct ApmGroupedRows: ViewModifier {
    @Environment(\.apmTheme) private var theme

    func body(content: Content) -> some View {
        content
            .listRowBackground(theme.groupedSurface.color)
            .listRowSeparatorTint(theme.groupedSeparator.color)
    }
}

extension View {
    /// A List styled as an APM grouped screen, such as an item's details.
    public func apmGroupedList() -> some View { modifier(ApmGroupedList()) }
    /// Rows, or a whole Section, of an APM grouped List.
    public func apmGroupedRows() -> some View { modifier(ApmGroupedRows()) }
    /// A grouped List's section header, moved out to sit just inside the
    /// card's edge (7 pt) instead of in line with the content inside it.
    public func apmSectionHeader() -> some View { padding(.leading, -(ApmTokens.gutter - 7)) }
}
