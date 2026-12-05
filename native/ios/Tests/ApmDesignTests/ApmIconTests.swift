import Testing
import UIKit
@testable import ApmDesign

@Test func everyDesignSystemIconHasAnImage() throws {
    let url = try #require(Bundle.module.url(forResource: "icons", withExtension: "json"))
    let names = try (JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any] ?? [:]).keys.sorted()
    #expect(names.count > 100)
    for n in names {
        if ApmIcon.brandImages.contains(n) {
            #expect(UIImage(named: n, in: ApmIcon.bundle, with: nil) != nil, "\(n) asset")
        } else {
            let sf = try #require(ApmIcon.symbols[n], "\(n) has no SF Symbol")
            #expect(UIImage(systemName: sf) != nil, "\(n) -> \(sf) is not an SF Symbol")
        }
    }
}
