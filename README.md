# ActionGeometryChange

A simple Swift Package that provides a streamlined API for monitoring geometry changes in SwiftUI views.

## Transformers

The `ActionGeometryChange` package uses the term `Transformer` to describe a function that will take the `GeometryProxy` or scroll geometry proxy and transform it to the value type required by the `actionGeometryChange(value:_:)` or `actionScrollGeometryChange(value:_:)` view modifiers.

### Geometry Transformers

- **Size**: The size transformer is used when you want to know the size changes of a view. There are two different variants. One returns the size as a `CGSize`, and the other allows you to specify a specific keypath of a size.
- **Frame**: The frame transformer is used when you want to know the frame changes of a view. Like with size, you are able to get the whole `CGRect` or a specific keypath of a frame.
- **Bounds**: The bounds transformer is used for the bound changes of a view. Like with frame, you are able to get the whole `CGRect` or a specific keypath of a bounds.
- **SafeAreaInsets**: The safe area insets transformer is used when you want to know the safe area insets changes of a view. There are two different variants. One returns the safe area insets as a `UIEdgeInsets`, and the other allows you to specify a specific keypath of a safe area insets.
- **AffineTransform**: The affine transform transformer is used when you want to know the affine transform changes of a view.
- **RectangleCornerInsets**: The rectangle corner insets transformer is used when you want to know the rectangle corner insets changes of a view. There are two different variants. One returns the rectangle corner insets as a `RectangleCornerInsets`, and the other allows you to specify a specific keypath of a rectangle corner insets.

### Scroll Geometry Transformers

- **Bounds**: The bounds transformer is used for the bound changes of a scroll view. You are able to get the whole `CGRect` or a specific keypath of bounds.
- **ContainerSize**: The container size transformer is used when you want to know the container size changes of a scroll view. There are two different variants. One returns the container size as a `CGSize`, and the other allows you to specify a specific keypath of a container size.
- **ContentInsets**: The content insets transformer is used when you want to know the content insets changes of a scroll view. There are two different variants. One returns the content insets as `EdgeInsets`, and the other allows you to specify a specific keypath of content insets.
- **ContentOffset**: The content offset transformer is used when you want to know the content offset changes of a scroll view. There are two different variants. One returns the content offset as a `CGPoint`, and the other allows you to specify a specific keypath of a content offset.
- **ContentSize**: The content size transformer is used when you want to know the content size changes of a scroll view. There are two different variants. One returns the content size as a `CGSize`, and the other allows you to specify a specific keypath of a content size.
- **VisibleRect**: The visible rect transformer is used when you want to know the visible rect changes of a scroll view. There are two different variants. One returns the visible rect as a `CGRect`, and the other allows you to specify a specific keypath of a visible rect.

## Example Usage

### Geometry Change

```swift
/// Instead of doing this:
view
  .onGeometryChange(for: CGFloat.self) { proxy in
    proxy.frame(in: .global).width
  } action : { newValue in
    watchedWidth = newValue
  }

// You can do this:
view
  .actionGeometryChange(value: $watchedWidth, .frame(\.width, in: .global))
```

### Scroll Geometry Change

```swift
/// Instead of doing this:
ScrollView {
  // content
}
.onScrollGeometryChange(for: CGFloat.self) { proxy in
  proxy.contentOffset.y
} action: { oldValue, newValue in
  scrollOffset = newValue
}

// You can do this:
ScrollView {
  // content
}
.actionScrollGeometryChange(value: $scrollOffset, .contentOffset(\.y))
```
## Adding `ActionGeometryChange` as a dependency

To use the `ActionGeometryChange` library in a SwiftPM project, add the following line to the dependencies in your Package.swift file:

```swift
.package(url: "https://github.com/bencmorrison/swift-actiongeometrychange.git", from: "<RELEASE_NUMBER>"),
```

include `ActionGeometryChange` as a dependency for your executable targets

```swift
.target(name: "<target>", dependencies: [
    .product(name: "ActionGeometryChange", package: "swift-actiongeometrychange"),
]),
```

## Contributing

If you would like to contribute to this at all that is awesome. Though I do reserve the right to say no to changes.

Please feel free to file issues as well.
