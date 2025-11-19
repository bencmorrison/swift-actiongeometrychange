// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

public typealias GeometryWatchable = Equatable & Sendable

/// The `GeometryTransformer` is used by the `ActionGeometryChangeViewModifier` to action
/// on defined geometry changes. Under the hood, the `transform` closure is called
/// by `onGeometryChange` and is the `of` argument of that.
public struct GeometryTransformer<T: GeometryWatchable>: Sendable {
  let transform: @Sendable (GeometryProxy) -> T
  
  /// Creates an instance of a `Transformer` that will transform the geometry proxy to the value
  /// type that wish to have updated.
  /// - Parameter transform: The transform to perform when a geometry change is actioned.
  public init(_ transform: @escaping @Sendable (GeometryProxy) -> T) {
    self.transform = transform
  }
}
