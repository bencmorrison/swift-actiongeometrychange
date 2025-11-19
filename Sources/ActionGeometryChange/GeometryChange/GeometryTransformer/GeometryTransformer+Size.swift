// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

extension GeometryTransformer where T == CGSize {
  /// A transformer that get the size from the geometry proxy
  public static let size: GeometryTransformer<T> = GeometryTransformer { $0.size }
}

extension GeometryTransformer where T == CGFloat {
  /// A transformer that gets a specific keypath from the size on the geometry proxy
  /// - Parameter keyPath: The keypath on the geometry proxy's size
  public static func size(_ keyPath: KeyPath<CGSize, CGFloat>) -> GeometryTransformer<T> {
    nonisolated(unsafe) let keyPath = keyPath
    return GeometryTransformer { $0.size[keyPath: keyPath] }
  }
}
