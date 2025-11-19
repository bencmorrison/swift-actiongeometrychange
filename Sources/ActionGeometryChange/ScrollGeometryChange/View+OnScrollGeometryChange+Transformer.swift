// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension View {
  /// Adds an action to be performed when a value, created from a scroll geometry proxy, changes.
  ///
  /// - Parameters:
  ///   - type: The type of value transformed from a scroll geometry proxy.
  ///   - transformer: A transformer that transforms a scroll geometry proxy to your type.
  ///   - action: A closure to run when the transformed data changes.
  ///   - oldValue: The old value that failed the comparison check.
  ///   - newValue: The new value that failed the comparison check.
  nonisolated
  public func onScrollGeometryChange<T: GeometryWatchable>(
    for type: T.Type,
    transformer: ScrollGeometryTransformer<T>,
    action: @escaping (_ oldValue: T, _ newValue: T) -> Void
  ) -> some View {
    onScrollGeometryChange(
      for: type.self,
      of: transformer.transform,
      action: action
    )
  }
}
