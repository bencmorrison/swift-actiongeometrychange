// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

/// The `GeometryTransformer` is used by the `ActionGeometryChangeViewModifier` to action
/// on defined geometry changes. Under the hood, the `transform` closure is called
/// by `onGeometryChange` and is the `of` argument of that.
@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
public struct ScrollGeometryTransformer<T: GeometryWatchable>: Sendable {
  let transform: @Sendable (ScrollGeometry) -> T
  
  /// Creates an instance of a `Transformer` that will transform the geometry proxy to the value
  /// type that wish to have updated.
  /// - Parameter transform: The transform to perform when a geometry change is actioned.
  public init(_ transform: @escaping @Sendable (ScrollGeometry) -> T) {
    self.transform = transform
  }
}
