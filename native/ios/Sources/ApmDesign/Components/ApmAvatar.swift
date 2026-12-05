import SwiftUI
import UIKit

/// A person's round photo, or their initial when there is none (bundle.js
/// Avatar). `image` is what an APM account profile holds: a data: URL or an
/// https URL.
public struct ApmAvatar: View {
    let name: String
    let image: String?
    let size: Double
    @Environment(\.apmTheme) private var theme

    public init(_ name: String, image: String? = nil, size: Double = 40) {
        self.name = name; self.image = image; self.size = size
    }

    public var body: some View {
        Group {
            if let ui = Self.decoded(image) {
                Image(uiImage: ui).resizable().scaledToFill()
            } else if let s = image, s.hasPrefix("https://"), let url = URL(string: s) {
                AsyncImage(url: url) { $0.resizable().scaledToFill() } placeholder: { initial }
            } else {
                initial
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .accessibilityHidden(true)
    }

    private var initial: some View {
        let p = theme.palette
        return Text(ApmItemIcon.letter(for: name))
            .font(.system(size: size * 0.42, weight: .semibold))
            .foregroundStyle(p.text.color)
            .frame(width: size, height: size)
            .background(p.fillActive.color)
    }

    private static let cache = NSCache<NSString, UIImage>()

    /// A data: URL's image, decoded once.
    static func decoded(_ s: String?) -> UIImage? {
        guard let s, s.hasPrefix("data:image"), let comma = s.firstIndex(of: ",") else { return nil }
        if let hit = cache.object(forKey: s as NSString) { return hit }
        guard let data = Data(base64Encoded: String(s[s.index(after: comma)...])), let img = UIImage(data: data) else { return nil }
        cache.setObject(img, forKey: s as NSString)
        return img
    }
}
