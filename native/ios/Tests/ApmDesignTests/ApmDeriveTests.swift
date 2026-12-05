import Foundation
import Testing
@testable import ApmDesign

private struct Golden: Decodable {
    struct Case: Decodable {
        struct Output: Decodable { let vars: [String: String]; let base: String }
        let id: String
        let input: ApmThemeInputs
        let output: Output
    }
    let cases: [Case]
}

private func golden() throws -> Golden {
    let url = try #require(Bundle.module.url(forResource: "themes", withExtension: "json"))
    return try JSONDecoder().decode(Golden.self, from: Data(contentsOf: url))
}

@Test func derivedThemesMatchThemesJs() throws {
    let g = try golden()
    #expect(g.cases.count >= 10)
    for c in g.cases {
        let (vars, dark) = ApmDerive.vars(c.input)
        #expect(dark == (c.output.base == "dark"), "\(c.id) base")
        for (k, v) in c.output.vars {
            #expect(vars[String(k.dropFirst(2))] == v, "\(c.id) \(k)")
        }
        #expect(vars.count == c.output.vars.count, "\(c.id) key count")
    }
}

@Test func presetsMatchDerivation() throws {
    for c in try golden().cases where !c.id.hasPrefix("custom") {
        let preset = try #require(ApmTokens.presets.first { $0.id == c.id })
        #expect(ApmDerive.palette(c.input).palette == preset.palette, "\(c.id)")
    }
}

@Test func everyTypeTokenResolves() {
    for t in ApmText.allCases { _ = t.font }
    #expect(ApmText.allCases.count == ApmTokens.type.count)
}
