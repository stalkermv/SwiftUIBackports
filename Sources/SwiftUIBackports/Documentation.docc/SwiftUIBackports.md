# ``SwiftUIBackports``

Use newer SwiftUI APIs on the earlier releases your app still supports.

## Overview

Backports keep the names of the native APIs. Where the OS ships the native API it
is used; elsewhere the backport takes over, with the limits noted on each symbol.

The package also reads subview traits, so custom containers can work with `tag(_:)`
and `selectionDisabled(_:)` the way `Picker` and `List` do.

Helpers that link against non-public SwiftUI symbols live in the separate
`SwiftUIBackportsUnsafe` product, which is not covered by semantic versioning.

## Topics

### Essentials

- <doc:GettingStarted>

### Subviews

- ``Subview``
- ``Subviews``
- ``ViewTree``
- ``ForEachSubview``
- ``ForEachSubviewCollection``
- ``GroupElementsOfContent``

### Trait values

- ``TraitCollectionValues``
- ``TraitValueKey``
