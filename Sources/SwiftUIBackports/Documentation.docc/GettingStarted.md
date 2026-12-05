# Getting started

Add the package and import it next to SwiftUI.

## Installation

```swift
.package(url: "https://github.com/stalkermv/SwiftUIBackports.git", from: "2.0.0-beta.1")
```

## Reacting to scrolling

```swift
import SwiftUI
import SwiftUIBackports

Text("Video")
    .onScrollVisibilityChange(threshold: 0.5) { isVisible in
        isPlaying = isVisible
    }
```

Before iOS 18 and tvOS 18 the visibility fallback ignores the threshold. The
`onScrollGeometryChange` fallback on iOS 17 and tvOS 17 needs the
`useSwiftUIIntrospect` package trait.

## Iterating over subviews

```swift
struct Card<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        VStack {
            ForEach(subviewsOf: content) { subview in
                subview.padding()
            }
        }
    }
}
```

## Reading traits

``TraitCollectionValues`` exposes the tag, custom trait values and the
selection-disabled flag of a ``Subview``. The flag is read from a private SwiftUI
trait by reflection and is `false` if a future OS renames it.
