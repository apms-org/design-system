import CoreImage.CIFilterBuiltins
import SwiftUI

/// ApprovalWords: the 4 words a new device and the approving device both
/// show, numbered, in mono, 2 by 2. The person compares them word by word,
/// never types them. large is for the new device, where they are the screen.
public struct ApmApprovalWords: View {
    let words: [String]
    let large: Bool
    @Environment(\.apmTheme) private var theme

    public init(_ words: [String], large: Bool = false) { self.words = words; self.large = large }

    public var body: some View {
        let p = theme.palette
        LazyVGrid(columns: [GridItem(.flexible(), spacing: ApmTokens.space2), GridItem(.flexible())], spacing: ApmTokens.space2) {
            ForEach(words.indices, id: \.self) { i in
                HStack(alignment: .firstTextBaseline, spacing: ApmTokens.space15) {
                    Text("\(i + 1)").apmText(.caption).monospacedDigit().foregroundStyle(p.textTertiary.color)
                    Text(words[i]).font(.system(large ? .title3 : .body, design: .monospaced, weight: .medium))
                        .foregroundStyle(p.text.color)
                    Spacer(minLength: 0)
                }
                .padding(.horizontal, ApmTokens.space3)
                .padding(.vertical, large ? ApmTokens.space3 : 10)
                .background(p.bgSubtle.color, in: RoundedRectangle(cornerRadius: ApmTokens.radiusMd, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: ApmTokens.radiusMd, style: .continuous).strokeBorder(p.border.color, lineWidth: 1))
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Approval words: " + words.joined(separator: ", "))
    }
}

/// QRCode: a payload as a QR code. Always near-black on white, whatever the
/// theme, as on desktop: scanners expect dark modules on a light ground.
public struct ApmQRCode: View {
    let payload: String
    let size: Double
    let label: String
    @Environment(\.apmTheme) private var theme

    public init(_ payload: String, size: Double = 184, label: String = "QR code") {
        self.payload = payload; self.size = size; self.label = label
    }

    public var body: some View {
        Group {
            if let image = Self.image(payload) {
                Image(uiImage: image).interpolation(.none).resizable().scaledToFit()
                    .padding(size * 0.06)
            } else {
                Color.clear
            }
        }
        .frame(width: size, height: size)
        .background(Color.white, in: RoundedRectangle(cornerRadius: ApmTokens.radiusLg, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: ApmTokens.radiusLg, style: .continuous).strokeBorder(theme.palette.border.color, lineWidth: 1))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
    }

    static func image(_ payload: String) -> UIImage? {
        let f = CIFilter.qrCodeGenerator()
        f.message = Data(payload.utf8)
        f.correctionLevel = "M"
        let tint = CIFilter.falseColor()
        tint.inputImage = f.outputImage
        tint.color0 = CIColor(red: 10 / 255, green: 10 / 255, blue: 10 / 255)
        tint.color1 = .white
        guard let img = tint.outputImage, let cg = CIContext().createCGImage(img, from: img.extent) else { return nil }
        return UIImage(cgImage: cg)
    }
}

/// Where a sync account stands, as one word with its icon and tone
/// (bundle.js SyncStatus). The word always comes with the icon.
public enum ApmSyncState: String, Sendable {
    case off, idle, syncing, offline, error, pending, password

    public var icon: String {
        switch self {
        case .off, .offline: "cloud-off"
        case .idle: "cloud-check"
        case .syncing: "refresh-cw"
        case .error: "triangle-alert"
        case .pending: "clock"
        case .password: "key-round"
        }
    }

    public var word: String {
        switch self {
        case .off: "Sync off"
        case .idle: "Up to date"
        case .syncing: "Syncing"
        case .offline: "Offline"
        case .error: "Sync error"
        case .pending: "Waiting for approval"
        case .password: "Needs your new password"
        }
    }

    public var tone: ApmTone {
        switch self {
        case .off, .syncing: .neutral
        case .idle: .success
        case .offline, .password: .warning
        case .error: .danger
        case .pending: .accent
        }
    }
}

public struct ApmSyncStatus: View {
    let state: ApmSyncState
    let word: String?
    @Environment(\.apmTheme) private var theme

    /// word replaces the state's own word ("Verify your email").
    public init(_ state: ApmSyncState, word: String? = nil) { self.state = state; self.word = word }

    public var body: some View {
        let p = theme.palette
        HStack(spacing: ApmTokens.space2) {
            ApmIcon.image(state.icon)
                .symbolEffect(.rotate, isActive: state == .syncing)
                .foregroundStyle((state.tone == .neutral ? p.textSecondary : state.tone.ink(p)).color)
                .accessibilityHidden(true)
            Text(word ?? state.word).apmText(.bodyMedium).foregroundStyle(p.text.color)
        }
    }
}

/// A device's platform as an icon and a name (bundle.js platformInfo).
public enum ApmPlatform {
    public static func info(_ platform: String) -> (icon: String, label: String) {
        let s = platform.lowercased()
        if s.hasPrefix("mac") || s.hasPrefix("darwin") || s.hasPrefix("osx") { return ("brand-apple", "macOS") }
        if s.hasPrefix("win") { return ("brand-windows", "Windows") }
        if s.hasPrefix("linux") { return ("brand-linux", "Linux") }
        if s.hasPrefix("ios") || s.hasPrefix("iphone") { return ("brand-apple", "iPhone") }
        if s.hasPrefix("ipad") { return ("brand-apple", "iPad") }
        if s.hasPrefix("android") { return ("brand-android", "Android") }
        return ("monitor", platform)
    }
}
