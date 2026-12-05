import SwiftUI

/// Reports whether a view is visible on screen.
///
/// On visionOS this is the native modifier. The UIKit fallback ignores
/// `threshold`: it reports `true` while any part of the view is inside the safe
/// area of the main screen, which it measures when the body is evaluated. On
/// other platforms it does nothing.
public struct ScrollVisibilityChangeBackportModifier: ViewModifier {
    let threshold: CGFloat
    let onChange: (Bool) -> Void

    public init(
        threshold: CGFloat = 0.5,
        action: @escaping (Bool) -> Void
    ) {
        self.threshold = threshold
        self.onChange = action
    }

    public func body(content: Content) -> some View {
        #if os(visionOS)
        // UIScreen is unavailable on visionOS, and the native modifier is available from visionOS 2.
        content
            .onScrollVisibilityChange(threshold: Double(threshold), onChange)
        #elseif canImport(UIKit) && !os(watchOS)
        let bounds = UIScreen.main.bounds
        content
            .onGeometryChange(for: Bool.self) { proxy in
                let safeAreaHeight = bounds.height - proxy.safeAreaInsets.top - proxy.safeAreaInsets.bottom
                let visibleHeight = min(proxy.frame(in: .global).maxY, bounds.height - proxy.safeAreaInsets.bottom) - max(proxy.frame(in: .global).minY, proxy.safeAreaInsets.top)
                let visibility = visibleHeight / safeAreaHeight
                let isVisible = visibility >= 0

                return isVisible
            } action: { new in
                onChange(new)
            }
        #else
        content
        #endif
    }
}
