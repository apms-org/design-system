import SwiftUI

/// Design-system icon names (bundle.js ICONS) to SF Symbols, so screens can
/// keep using the names the desktop app and the engine use. Brand marks with
/// no SF Symbol are images in the package's asset catalog.
public enum ApmIcon {
    public static let symbols: [String: String] = [
        "activity": "waveform.path.ecg", "archive": "archivebox", "arrow-left": "arrow.left", "arrow-right": "arrow.right",
        "arrow-up-down": "arrow.up.arrow.down", "arrow-up-right": "arrow.up.right", "at-sign": "at", "audio-lines": "waveform", "award": "rosette",
        "badge-check": "checkmark.seal", "bell": "bell", "book-open": "book", "bot": "brain", "building-2": "building.2",
        "calendar": "calendar", "check-check": "checklist.checked", "check": "checkmark", "chevron-down": "chevron.down",
        "chevron-left": "chevron.left", "chevron-right": "chevron.right", "chevron-up": "chevron.up",
        "chevrons-up-down": "chevron.up.chevron.down", "circle-alert": "exclamationmark.circle", "circle-check": "checkmark.circle",
        "circle-dot": "smallcircle.filled.circle", "circle-help": "questionmark.circle", "circle-pause": "pause.circle",
        "circle-x": "xmark.circle", "clock": "clock", "cloud-check": "checkmark.icloud", "cloud-off": "icloud.slash",
        "cloud-upload": "icloud.and.arrow.up", "cloud": "cloud", "command": "command", "contact": "person.crop.rectangle",
        "container": "shippingbox", "copy-plus": "plus.square.on.square", "copy": "doc.on.doc", "cpu": "cpu",
        "credit-card": "creditcard", "dices": "dice", "download": "arrow.down.to.line", "ellipsis-vertical": "ellipsis",
        "ellipsis": "ellipsis", "eraser": "eraser", "external-link": "arrow.up.forward.square", "eye-off": "eye.slash",
        "eye": "eye", "file-archive": "doc.zipper", "file-down": "arrow.down.doc", "file-key": "lock.doc",
        "file-lock-2": "lock.doc", "file-text": "doc.text", "file-up": "arrow.up.doc", "file": "doc", "files": "doc.on.doc",
        "filter": "line.3.horizontal.decrease", "fingerprint": "touchid", "folder-open": "folder", "folder-plus": "folder.badge.plus",
        "folder": "folder", "gauge": "gauge.with.dots.needle.33percent", "git-branch": "arrow.triangle.branch",
        "git-commit-horizontal": "circle.and.line.horizontal", "globe-lock": "network.badge.shield.half.filled", "globe": "globe",
        "hard-drive": "externaldrive", "hash": "number", "heart-pulse": "heart.text.square", "history": "clock.arrow.circlepath",
        "house": "house", "id-card": "person.text.rectangle", "image": "photo", "images": "photo.on.rectangle", "info": "info.circle", "key-round": "key",
        "key-square": "key", "key": "key.horizontal", "keyboard": "keyboard", "landmark": "building.columns",
        "laptop": "laptopcomputer", "layers": "square.stack.3d.up", "layout-grid": "square.grid.2x2", "life-buoy": "lifepreserver",
        "link-2": "link", "list-filter": "line.3.horizontal.decrease.circle", "list": "list.bullet", "lock-keyhole": "lock",
        "lock-open": "lock.open", "lock": "lock", "log-in": "arrow.right.square", "log-out": "rectangle.portrait.and.arrow.right",
        "mail": "envelope", "map-pin": "mappin", "maximize-2": "arrow.up.left.and.arrow.down.right",
        "mcp": "point.3.connected.trianglepath.dotted", "minus": "minus", "monitor": "desktopcomputer", "moon": "moon",
        "mouse-pointer-click": "cursorarrow.click", "music": "music.note", "network": "network", "package": "shippingbox",
        "palette": "paintpalette", "panel-left": "sidebar.left", "pause": "pause.fill", "pencil": "pencil", "phone": "phone", "pill": "pills",
        "plane": "airplane", "play": "play.fill", "plug": "powerplug", "plus": "plus", "power": "power", "puzzle": "puzzlepiece", "qr-code": "qrcode",
        "radar": "dot.radiowaves.left.and.right", "refresh-ccw": "arrow.counterclockwise", "refresh-cw": "arrow.clockwise",
        "rotate-ccw": "arrow.uturn.backward", "rotate-cw": "arrow.uturn.forward", "save": "square.and.arrow.down",
        "scale": "scalemass", "scroll-text": "scroll", "search": "magnifyingglass", "send": "paperplane", "server": "server.rack",
        "settings": "gearshape", "shield-alert": "exclamationmark.shield", "shield-check": "checkmark.shield",
        "shield-off": "shield.slash", "shield": "shield", "ship-wheel": "helm", "sliders-horizontal": "slider.horizontal.3",
        "smartphone": "iphone", "sparkles": "sparkles", "square-pen": "square.and.pencil", "star": "star",
        "sticky-note": "note.text", "store": "storefront", "sun": "sun.max", "tag": "tag", "terminal-square": "apple.terminal",
        "terminal": "terminal", "ticket": "ticket", "timer": "timer", "trash-2": "trash", "trash": "trash",
        "triangle-alert": "exclamationmark.triangle", "undo-2": "arrow.uturn.backward", "unlink": "scissors",
        "upload": "arrow.up.to.line", "user-round": "person.crop.circle", "user": "person", "users": "person.2",
        "video": "video", "volume-2": "speaker.wave.2", "volume-x": "speaker.slash", "webhook": "point.3.filled.connected.trianglepath.dotted", "wifi": "wifi", "workflow": "flowchart",
        "x": "xmark", "zap": "bolt", "zoom-in": "plus.magnifyingglass", "zoom-out": "minus.magnifyingglass", "brand-apple": "apple.logo",
    ]

    /// Brand marks drawn from the design system's own paths (Resources).
    public static let brandImages: Set<String> = ["brand-android", "brand-linux", "brand-windows"]

    public static let bundle = Bundle.module

    public static func image(_ name: String) -> Image {
        if brandImages.contains(name) { return Image(name, bundle: .module) }
        return Image(systemName: symbols[name] ?? "questionmark.square.dashed")
    }
}
