// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGRect {
  /// A transformer that gets the bounds from the scroll geometry proxy
  public static let bounds = ScrollGeometryTransformer { $0.bounds }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGFloat {
  /// A transformer that gets a specific keypath from the bounds on the scroll geometry proxy
  /// - Parameter keyPath: The keypath on the scroll geometry proxy's bounds
  public static func bounds(_ keyPath: KeyPath<CGRect, CGFloat>) -> ScrollGeometryTransformer {
    nonisolated(unsafe) let keyPath = keyPath
    return ScrollGeometryTransformer { $0.bounds[keyPath: keyPath] }
  }
}
