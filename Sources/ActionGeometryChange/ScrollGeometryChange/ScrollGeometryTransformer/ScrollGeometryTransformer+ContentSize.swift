// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGSize {
  /// A transformer that gets the content size from the scroll geometry proxy
  public static let contentSize = ScrollGeometryTransformer { $0.contentSize }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGFloat {
  /// A transformer that gets a specific keypath from the content size on the scroll geometry proxy
  /// - Parameter keyPath: The keypath on the scroll geometry proxy's content size
  public static func contentSize(_ keyPath: KeyPath<CGSize, CGFloat>) -> ScrollGeometryTransformer {
    nonisolated(unsafe) let keyPath = keyPath
    return ScrollGeometryTransformer { $0.contentSize[keyPath: keyPath] }
  }
}
