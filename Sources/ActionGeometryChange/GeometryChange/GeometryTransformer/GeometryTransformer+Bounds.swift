// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension GeometryTransformer where T == CGRect? {
  /// A transformer that will get the bounds of the provided coordinate space from the geometry proxy
  /// - Parameter coordinateSpace: The coordinate space that should be used for the bounds
  public static func bounds(of coordinateSpace: NamedCoordinateSpace) -> GeometryTransformer<T> {
    nonisolated(unsafe) let coordinateSpace = coordinateSpace
    return GeometryTransformer { $0.bounds(of: coordinateSpace) }
  }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension GeometryTransformer where T == CGFloat? {
  /// A transformer that will get a keypath from the bounds of the provided coordinate space from the geometry proxy
  /// - Parameter coordinateSpace: The coordinate space that should be used for the bounds
  public static func bounds(_ keyPath: KeyPath<CGRect, CGFloat>, of coordinateSpace: NamedCoordinateSpace) -> GeometryTransformer<T> {
    nonisolated(unsafe) let keyPath = keyPath
    nonisolated(unsafe) let coordinateSpace = coordinateSpace
    return GeometryTransformer { $0.bounds(of: coordinateSpace)?[keyPath: keyPath] }
  }
}
