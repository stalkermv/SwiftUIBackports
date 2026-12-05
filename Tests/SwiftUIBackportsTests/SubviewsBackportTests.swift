import SwiftUI
import Testing
@testable import SwiftUIBackports

@Suite("Subview iteration backports")
@MainActor
struct SubviewsBackportTests {
    @Test("ForEach(subviewsOf:) visits every child in order")
    func forEach() {
        var visited: [Int?] = []

        render(VStack {
            ForEach(subviewsOf: Group {
                Text("a").tag(1)
                Text("b")
                Text("c").tag(3)
            }) { subview in
                let _ = visited.append(subview.traitValues.tag(for: Int.self))
                subview
            }
        })

        // The renderer may evaluate the body more than once.
        #expect(Array(visited.prefix(3)) == [1, nil, 3])
        #expect(visited.count.isMultiple(of: 3))
    }

    @Test("Group(subviews:) hands all children to the transform", arguments: [0, 1, 3])
    func group(count: Int) {
        var received: [Int] = []

        render(VStack {
            Group(subviews: ForEach(0..<count, id: \.self) { Text("\($0)") }) { subviews in
                let _ = received.append(subviews.count)
                Color.clear.frame(width: 1, height: 1)
            }
        })

        #expect(received.last == count)
    }
}
