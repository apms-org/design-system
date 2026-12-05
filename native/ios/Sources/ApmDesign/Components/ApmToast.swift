import SwiftUI

/// Toast: a short confirmation ("Password copied") on a Liquid Glass
/// capsule above the tab bar. It goes away by itself after a few seconds.
public struct ApmToastMessage: Equatable, Identifiable, Sendable {
    public let id = UUID()
    public let text: String
    public let icon: String
    public let tone: ApmTone

    public init(_ text: String, icon: String = "check", tone: ApmTone = .neutral) {
        self.text = text; self.icon = icon; self.tone = tone
    }

    public static func == (a: Self, b: Self) -> Bool { a.id == b.id }
}

struct ApmToastHost: ViewModifier {
    @Binding var message: ApmToastMessage?
    @Environment(\.apmTheme) private var theme

    func body(content: Content) -> some View {
        content.overlay(alignment: .bottom) {
            if let m = message {
                let p = theme.palette
                HStack(spacing: ApmTokens.space2) {
                    ApmIcon.image(m.icon).foregroundStyle((m.tone == .neutral ? p.text : m.tone.ink(p)).color)
                    Text(m.text).apmText(.subheadlineMedium).foregroundStyle(p.text.color)
                }
                .padding(.horizontal, ApmTokens.space4)
                .frame(minHeight: ApmTokens.touchMin)
                .glassEffect(.regular, in: Capsule())
                .padding(.bottom, 72)
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .accessibilityAddTraits(.isStaticText)
                .task(id: m.id) {
                    AccessibilityNotification.Announcement(m.text).post()
                    try? await Task.sleep(for: .seconds(2.4))
                    withAnimation(.easeIn(duration: 0.2)) { if message?.id == m.id { message = nil } }
                }
            }
        }
        .animation(.spring(duration: 0.3), value: message)
        .sensoryFeedback(.success, trigger: message?.id) { _, new in new != nil }
    }
}

extension View {
    public func apmToast(_ message: Binding<ApmToastMessage?>) -> some View { modifier(ApmToastHost(message: message)) }
}
