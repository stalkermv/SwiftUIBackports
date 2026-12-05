import SwiftUI
import Testing
@testable import SwiftUIBackportModifiers

@Suite("ScrollGeometry")
struct ScrollGeometryTests {
    private let geometry = ScrollGeometry(
        contentOffset: CGPoint(x: 10, y: 100),
        contentSize: CGSize(width: 320, height: 2000),
        contentInsets: EdgeInsets(top: 44, leading: 4, bottom: 34, trailing: 6),
        containerSize: CGSize(width: 320, height: 600)
    )

    @Test("The visible rect is the offset and container reduced by the insets")
    func visibleRect() {
        #expect(geometry.visibleRect == CGRect(x: 14, y: 144, width: 310, height: 522))
    }

    @Test("The bounds ignore the insets")
    func bounds() {
        #expect(geometry.bounds == CGRect(x: 10, y: 100, width: 320, height: 600))
    }
}
