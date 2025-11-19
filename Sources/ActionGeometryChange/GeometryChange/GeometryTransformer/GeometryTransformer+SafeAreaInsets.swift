// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

extension GeometryTransformer where T == EdgeInsets {
  /// A transformer that get the safeAreaInsets from the geometry proxy
  public static let safeAreaInset: GeometryTransformer<T> = GeometryTransformer { $0.safeAreaInsets }
}

extension GeometryTransformer where T == CGFloat {
  /// A transformer that gets a specific keypath from the safeAreaInset on the geometry proxy
  /// - Parameter keyPath: The keypath on the geometry proxy's safeAreaInset
  public func safeAreaInset(_ keyPath: KeyPath<EdgeInsets, CGFloat>) -> GeometryTransformer<T> {
    nonisolated(unsafe) let keyPath = keyPath
    return GeometryTransformer { $0.safeAreaInsets[keyPath: keyPath] }
  }
}
