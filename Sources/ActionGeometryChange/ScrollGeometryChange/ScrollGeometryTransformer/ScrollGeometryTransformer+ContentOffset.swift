// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGPoint {
  /// A transformer that gets the content offset from the scroll geometry proxy
  public static let contentOffset = ScrollGeometryTransformer { $0.contentOffset }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGFloat {
  /// A transformer that gets a specific keypath from the content offset on the scroll geometry proxy
  /// - Parameter keyPath: The keypath on the scroll geometry proxy's content offset
  public static func contentOffset(_ keyPath: KeyPath<CGPoint, CGFloat>) -> ScrollGeometryTransformer {
    nonisolated(unsafe) let keyPath = keyPath
    return ScrollGeometryTransformer { $0.contentOffset[keyPath: keyPath] }
  }
}
