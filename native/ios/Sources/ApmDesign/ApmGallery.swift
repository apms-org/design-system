import SwiftUI

/// Every native component in one screen, with real APM content, for
/// checking the port against the web specimens in both themes. The iPhone
/// app opens it from a debug build; Xcode previews show it too.
public struct ApmGallery: View {
    @State private var choice: ApmThemeChoice
    @State private var faceID = true
    @State private var autofill = false
    @State private var kind = "Random"
    @State private var password = "fjcq8w2{%,7l^Uk&R!-Z"
    @State private var email = ""
    @State private var toast: ApmToastMessage?

    let anchor: UnitPoint

    /// anchor picks where the gallery opens, for screenshots of each part.
    public init(theme: ApmThemeChoice = .system, anchor: UnitPoint = .top) {
        _choice = State(initialValue: theme)
        self.anchor = anchor
    }

    public var body: some View {
        NavigationStack {
            GalleryBody(faceID: $faceID, autofill: $autofill, kind: $kind, password: $password, email: $email, toast: $toast, choice: $choice)
                .navigationTitle("Components")
                .navigationBarTitleDisplayMode(.large)
                .defaultScrollAnchor(anchor)
        }
        .apmTheme(choice)
    }
}

private struct GalleryBody: View {
    @Binding var faceID: Bool
    @Binding var autofill: Bool
    @Binding var kind: String
    @Binding var password: String
    @Binding var email: String
    @Binding var toast: ApmToastMessage?
    @Binding var choice: ApmThemeChoice
    @Environment(\.apmTheme) private var theme

    var body: some View {
        ApmScreen {
            Picker("Theme", selection: Binding(get: { themeId }, set: { choice = $0 == "system" ? .system : .preset($0) })) {
                Text("System").tag("system")
                ForEach(ApmTokens.presets) { Text($0.name).tag($0.id) }
            }
            .pickerStyle(.menu)

            ApmGroup("Buttons") {
                VStack(alignment: .leading, spacing: ApmTokens.space3) {
                    ApmButton("Copy and keep", icon: "check", size: .large, fullWidth: true) { toast = ApmToastMessage("Password copied") }
                    HStack {
                        ApmButton("Change", variant: .secondary) {}
                        ApmButton("Cancel", variant: .ghost) {}
                        ApmButton("Delete", variant: .danger) {}
                    }
                    HStack {
                        ApmButton("Saving", isLoading: true) {}
                        ApmButton("Disabled") {}.disabled(true)
                        ApmIconButton("ellipsis", label: "More actions", filled: true) {}
                        ApmIconButton("star", label: "Add to favorites") {}
                    }
                }
                .padding(ApmTokens.space4)
            }

            ApmGroup("Unlock", footer: "Face ID unlocks the vault on this iPhone. Your master password still works.") {
                ApmToggleRow("Face ID", icon: "fingerprint", isOn: $faceID)
                ApmRow("Auto-lock", icon: "timer", accessory: .valueChevron("5 minutes"))
                ApmRow("Require recovery after wrong passwords", accessory: .valueChevron("Off"))
                ApmToggleRow("Autofill passwords", subtitle: "Fill logins in Safari and apps.", icon: "key-round", isOn: $autofill)
            }

            ApmGroup("Login") {
                Group {
                    ApmFieldRow("Username", value: "9503391526")
                    ApmFieldRow("Password", value: "fjcq8w2{%,7l^Uk&R!-Z", masked: true)
                    ApmFieldRow("Password", value: "fjcq8w2{%,7l^Uk&R!-Z", mono: true)
                    HStack {
                        Text("One-time code").apmText(.body).foregroundStyle(theme.palette.text.color)
                        Spacer()
                        ApmTotpCode(code: "164500", expiresAt: Date().addingTimeInterval(4), large: false)
                    }
                }
                .padding(.horizontal, ApmTokens.space4).padding(.vertical, 11)
            }

            ApmGroup("Vault rows") {
                HStack(spacing: ApmTokens.space3) {
                    ApmItemIcon(.letter(ApmItemIcon.letter(for: "Zerodha")))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Zerodha").apmText(.body)
                        Text("9503391526").apmText(.subheadline).foregroundStyle(theme.palette.textSecondary.color)
                    }
                    Spacer()
                    ApmBadge("Weak", tone: .warning, icon: "triangle-alert")
                }
                .padding(.horizontal, ApmTokens.space4).frame(minHeight: ApmTokens.itemRow)
                HStack(spacing: ApmTokens.space3) {
                    ApmItemIcon(.icon("credit-card"))
                    Text("HDFC Millennia").apmText(.body)
                    Spacer()
                    ApmBadge("Reused", tone: .danger)
                }
                .padding(.horizontal, ApmTokens.space4).frame(minHeight: ApmTokens.itemRow)
            }

            ApmGroup("Generator") {
                VStack(alignment: .leading, spacing: ApmTokens.space3) {
                    Picker("Kind", selection: $kind) {
                        ForEach(["Random", "Passphrase", "PIN"], id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)
                    Text(password).apmText(.code).textSelection(.enabled)
                    ApmStrengthMeter(score: 4, bits: 129)
                }
                .padding(ApmTokens.space4)
            }

            ApmTextField("Email", text: $email, prompt: "you@example.com", contentType: .emailAddress)
            ApmTextField("Master password", text: $password, secure: true, contentType: .password)

            ApmCallout("Similar password", message: "Almost the same as Resend. A leak of one makes the others easy to guess.", actionTitle: "Change password") {}
            ApmCallout("Synced just now", tone: .success)
            ApmEmptyState("No codes yet", icon: "timer", message: "Add a two-factor code from a QR code or a setup key.", actionTitle: "Add code") {}
        }
        .apmToast($toast)
    }

    private var themeId: String {
        if case .preset(let id) = choice { return id }
        return "system"
    }
}

#Preview("Light") { ApmGallery(theme: .preset("light")) }
#Preview("Dark") { ApmGallery(theme: .preset("dark")) }
