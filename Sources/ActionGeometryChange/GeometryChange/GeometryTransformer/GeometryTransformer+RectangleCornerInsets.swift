// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *)
extension GeometryTransformer where T == RectangleCornerInsets {
  /// A transformer that get the containerCornerInsets from the geometry proxy
  public static let containerCornerInsets: GeometryTransformer<T> = GeometryTransformer { $0.containerCornerInsets }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *)
extension GeometryTransformer where T == CGSize {
  /// A transformer that gets a specific keypath from the containerCornerInsets on the geometry proxy
  /// - Parameter keyPath: The keypath on the geometry proxy's containerCornerInsets
  public static func containerCornerInsets(_ keyPath: KeyPath<RectangleCornerInsets, CGSize>)
    -> GeometryTransformer<T>
  {
    nonisolated(unsafe) let keyPath = keyPath
    return GeometryTransformer { $0.containerCornerInsets[keyPath: keyPath] }
  }
}
