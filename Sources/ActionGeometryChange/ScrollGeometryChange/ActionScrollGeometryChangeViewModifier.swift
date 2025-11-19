// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

/// This ViewModifier is an adjusted version of `onScrollGeometryChange` that allows you to
/// quickly watch for scroll geometry changes and update a value based on those changes.
/// The idea is instead of having multiple line `onScrollGeometryChange` that can get quite
/// wordy, you are able to have a one liner view modifier to do the work.
@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
public struct ActionScrollGeometryChangeViewModifier<T: GeometryWatchable>: ViewModifier {
  /// The value to update when there is a geometry change
  @Binding public var value: T
  /// The transformer that will be run when the geometry change happens.
  public let transformer: ScrollGeometryTransformer<T>
  /// When true, only when the new value does not equal the new value will
  /// `value` be updated.
  public let updateValueOnlyIfDifferent: Bool
  
  public func body(content: Content) -> some View {
    content
      .onScrollGeometryChange(
        for: T.self,
        of: transformer.transform,
        action: updateValue
      )
  }
  
  private func updateValue(_ oldValue: T, _ newValue: T) {
    if updateValueOnlyIfDifferent && value == newValue { return }
    value = newValue
  }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension View {
  /// Adds an action to update a value based on a scroll geometry proxy change.
  /// This is a wrapper to the `onScrollGeometryChange(for:of:action)` that allows for
  /// a bit more of a streamlined way of using the `onScrollGeometryChange` View Modifier.
  ///
  /// - Note: Transformer can be run often, if you want to prevent the same value
  /// being sent, ensure you set `updateValueOnlyIfDifferent` to true (default),
  /// **however** keep in mind that you still are processing the updates, even if
  /// you don't get the value update.
  ///
  /// - Parameters:
  ///   - value: The value you'd like to update when there is a scroll geometry change.
  ///   - transformer: The transformer you'd like use to update your chosen value.
  ///   - updateValueOnlyIfDifferent: When true, `value` will only be updated when
  ///     the value is not equal to `value`'s current value.
  public func actionScrollGeometryChange<T: GeometryWatchable>(
    value: Binding<T>,
    _ transformer: ScrollGeometryTransformer<T>,
    updateValueOnlyIfDifferent: Bool = true
  ) -> some View {
    modifier(
      ActionScrollGeometryChangeViewModifier(
        value: value,
        transformer: transformer,
        updateValueOnlyIfDifferent: updateValueOnlyIfDifferent
      )
    )
  }
}
