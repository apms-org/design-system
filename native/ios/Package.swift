// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "ApmDesign",
    platforms: [.iOS(.v26)],
    products: [.library(name: "ApmDesign", targets: ["ApmDesign"])],
    targets: [
        .target(name: "ApmDesign", resources: [.process("Resources")]),
        .testTarget(name: "ApmDesignTests", dependencies: ["ApmDesign"], resources: [.copy("themes.json"), .copy("icons.json")]),
    ]
)
