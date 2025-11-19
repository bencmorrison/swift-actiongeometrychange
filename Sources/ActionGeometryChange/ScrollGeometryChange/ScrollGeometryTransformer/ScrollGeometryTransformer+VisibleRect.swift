// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGRect {
  /// A transformer that gets the visible rect from the scroll geometry proxy
  public static let visibleRect = ScrollGeometryTransformer { $0.visibleRect }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGFloat {
  /// A transformer that gets a specific keypath from the visible rect on the scroll geometry proxy
  /// - Parameter keyPath: The keypath on the scroll geometry proxy's visible rect
  public static func visibleRect(_ keyPath: KeyPath<CGRect, CGFloat>) -> ScrollGeometryTransformer {
    nonisolated(unsafe) let keyPath = keyPath
    return ScrollGeometryTransformer { $0.visibleRect[keyPath: keyPath] }
  }
}
