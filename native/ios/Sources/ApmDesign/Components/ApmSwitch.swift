import SwiftUI
import UIKit

/// Switch in APM's own colours: the track takes the theme's primary (ink in
/// light, near-white in dark) and the thumb its on-primary, as on desktop.
/// It is the system UISwitch, so it keeps iOS's Liquid Glass thumb, haptics
/// and VoiceOver. Pair it with a label through ApmToggleRow.
public struct ApmSwitch: UIViewRepresentable {
    @Binding var isOn: Bool
    let label: String
    @Environment(\.apmTheme) private var theme
    @Environment(\.isEnabled) private var enabled

    public init(isOn: Binding<Bool>, label: String) {
        _isOn = isOn
        self.label = label
    }

    public func makeUIView(context: Context) -> UISwitch {
        let s = UISwitch()
        s.addTarget(context.coordinator, action: #selector(Coordinator.changed(_:)), for: .valueChanged)
        s.setContentHuggingPriority(.required, for: .horizontal)
        return s
    }

    public func updateUIView(_ s: UISwitch, context: Context) {
        context.coordinator.isOn = $isOn
        if s.isOn != isOn { s.setOn(isOn, animated: context.transaction.animation != nil) }
        s.onTintColor = UIColor(theme.palette.primary.color)
        s.thumbTintColor = isOn ? UIColor(theme.palette.onPrimary.color) : nil
        s.isEnabled = enabled
        s.accessibilityLabel = label
    }

    public func makeCoordinator() -> Coordinator { Coordinator(isOn: $isOn) }

    public final class Coordinator: NSObject {
        var isOn: Binding<Bool>
        init(isOn: Binding<Bool>) { self.isOn = isOn }
        @objc func changed(_ s: UISwitch) {
            isOn.wrappedValue = s.isOn
            s.thumbTintColor = s.isOn ? s.thumbTintColor : nil
        }
    }
}
