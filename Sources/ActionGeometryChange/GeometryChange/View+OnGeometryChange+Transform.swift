// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

extension View {
  /// Adds an action to be performed when a value, created from a geometry proxy, changes.
  ///
  /// For easily responding to geometry changes of a scroll view, see the
  /// ``View/onScrollGeometryChange(for:of:action:)`` modifier.
  ///
  /// - Parameters:
  ///   - type: The type of value transformed from a ``GeometryProxy``.
  ///   - transform: A closure that transforms a ``GeometryProxy``
  ///     to your type.
  ///   - action: A closure to run when the transformed data changes.
  ///   - newValue: The new value that failed the comparison check.
  @preconcurrency
  nonisolated
    public func onGeometryChange<T: GeometryWatchable>(
      for type: T.Type,
      transformer: GeometryTransformer<T>,
      action: @escaping (_ newValue: T) -> Void
    ) -> some View
  {
    onGeometryChange(for: type, of: transformer.transform, action: action)
  }

  /// Adds an action to be performed when a value, created from a geometry proxy, changes.
  ///
  /// - Parameters:
  ///   - type: The type of value transformed from a ``GeometryProxy``.
  ///   - transform: A closure that transforms a ``GeometryProxy``
  ///     to your type.
  ///   - action: A closure to run when the transformed data changes.
  ///   - oldValue: The old value that failed the comparison check.
  ///   - newValue: The new value that failed the comparison check.
  @available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 10.0, *)
  @preconcurrency
  nonisolated
    public func onGeometryChange<T: GeometryWatchable>(
      for type: T.Type,
      transformer: GeometryTransformer<T>,
      action: @escaping (_ oldValue: T, _ newValue: T) -> Void
    ) -> some View
  {
    onGeometryChange(for: type, of: transformer.transform, action: action)
  }
}
