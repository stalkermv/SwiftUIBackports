import SwiftUI
@testable import SwiftUIBackports

/// Renders a view once, so that its builders and bodies are evaluated.
@MainActor
func render(_ view: some View) {
    _ = ImageRenderer(content: view).cgImage
}

/// The children SwiftUI sees for the content of a container.
@MainActor
func extractSubviews<Content: View>(@ViewBuilder content: @escaping () -> Content) -> [SwiftUIBackports.Subview] {
    var captured: [SwiftUIBackports.Subview] = []
    render(ViewTree(content) { children in
        let _ = { captured = Array(children) }()
        Color.clear.frame(width: 1, height: 1)
    })
    return captured
}
