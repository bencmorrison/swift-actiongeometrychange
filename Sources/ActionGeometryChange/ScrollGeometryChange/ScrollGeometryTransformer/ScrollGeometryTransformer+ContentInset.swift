// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == EdgeInsets {
  /// A transformer that gets the content insets from the scroll geometry proxy
  public static let contentInsets = ScrollGeometryTransformer { $0.contentInsets }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension ScrollGeometryTransformer where T == CGFloat {
  /// A transformer that gets a specific keypath from the content insets on the scroll geometry proxy
  /// - Parameter keyPath: The keypath on the scroll geometry proxy's content insets
  public static func contentInsets(_ keyPath: KeyPath<EdgeInsets, CGFloat>) -> ScrollGeometryTransformer {
    nonisolated(unsafe) let keyPath = keyPath
    return ScrollGeometryTransformer { $0.contentInsets[keyPath: keyPath] }
  }
}
