import SwiftUI
import Testing
@testable import SwiftUIBackports

private struct BadgeKey: TraitValueKey {
    static let defaultValue = "none"
}

@Suite("Trait values: custom keys")
@MainActor
struct TraitValueTests {
    @Test("traitValue is read back per child, with the key's default elsewhere")
    func customValue() {
        let subviews = extractSubviews {
            Text("a").traitValue(BadgeKey.self, "new")
            Text("b")
            VStack { Text("c").traitValue(BadgeKey.self, "inside") }
        }

        #expect(subviews.map { $0.traitValues[BadgeKey.self] } == ["new", "none", "none"])
    }
}
