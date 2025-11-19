// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGSize {
  /// A transformer that gets the container size from the scroll geometry proxy
  public static let containerSize = ScrollGeometryTransformer { $0.containerSize }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGFloat {
  /// A transformer that gets a specific keypath from the container size on the scroll geometry proxy
  /// - Parameter keyPath: The keypath on the scroll geometry proxy's container size
  public static func containerSize(_ keyPath: KeyPath<CGSize, CGFloat>) -> ScrollGeometryTransformer {
    nonisolated(unsafe) let keyPath = keyPath
    return ScrollGeometryTransformer { $0.containerSize[keyPath: keyPath] }
  }
}
