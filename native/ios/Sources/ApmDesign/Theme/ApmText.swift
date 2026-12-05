import SwiftUI

/// The phone type scale (tokens.json phone.type). SF Pro through Apple's
/// text styles, so every size follows Dynamic Type.
public enum ApmText: String, CaseIterable, Sendable {
    case largeTitle = "large-title"
    case title1 = "title-1"
    case title2 = "title-2"
    case title3 = "title-3"
    case headline
    case body
    case bodyMedium = "body-medium"
    case callout
    case subheadline
    case subheadlineMedium = "subheadline-medium"
    case footnote
    case caption
    case captionMedium = "caption-medium"
    case code
    case codeLarge = "code-large"

    var spec: ApmTypeSpec { ApmTokens.type[rawValue]! }

    var textStyle: Font.TextStyle {
        switch spec.iosStyle {
        case "largeTitle": .largeTitle
        case "title": .title
        case "title2": .title2
        case "title3": .title3
        case "headline": .headline
        case "callout": .callout
        case "subheadline": .subheadline
        case "footnote": .footnote
        case "caption": .caption
        default: .body
        }
    }

    var weight: Font.Weight {
        switch spec.weight {
        case 700...: .bold
        case 600..<700: .semibold
        case 500..<600: .medium
        default: .regular
        }
    }

    public var font: Font {
        .system(textStyle, design: spec.mono ? .monospaced : .default, weight: weight)
    }
}

extension View {
    public func apmText(_ style: ApmText) -> some View { font(style.font) }
}
