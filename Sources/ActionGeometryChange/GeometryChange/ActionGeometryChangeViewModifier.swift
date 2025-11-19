// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

/// This ViewModifier is an adjusted version of `onGeometryChange` that allows you to
/// quickly watch for geometry changes and update a value based on those changes.
/// The idea is instead of having multiple line `onGeometryChange` that can get quite
/// wordy, you are able to have a one liner view modifier to do the work.
public struct ActionGeometryChangeViewModifier<T: GeometryWatchable>: ViewModifier {
  /// The value to update when there is a geometry change
  @Binding public var value: T
  /// The transformer that will be run when the geometry change happens.
  public let transformer: GeometryTransformer<T>
  /// When true, only when the new value does not equal the new value will
  /// `value` be updated.
  public let updateValueOnlyIfDifferent: Bool
  
  public func body(content: Content) -> some View {
    if #available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 10.0, *) {
      content
        .onGeometryChange(
          for: T.self,
          of: transformer.transform,
          action: updateValue
        )
    } else {
      content
        .onGeometryChange(
          for: T.self,
          of: transformer.transform,
          action: { updateValue(value, $0) }
        )
    }
  }
  
  private func updateValue(_ oldValue: T, _ newValue: T) {
    if updateValueOnlyIfDifferent && value == newValue { return }
    value = newValue
  }
}

extension View {
  /// Adds an action to update a value based on a geometry proxy change.
  /// This is a wrapper to the `onGeometryChange(for:of:action)` that allows for
  /// a bit more of a streamlined way of using the `onGeometryChange` View Modifier.
  ///
  /// An example of the usage, where you can watch for the change of the width of a
  /// view. When the gray view is added or removed `blueWidth` will update. `grayWidth`
  /// will start at zero and update to a value, however when removed, this value does not
  /// update.
  ///
  /// ```swift
  /// struct PreviewView: View {
  ///  @State var blueWidth: CGFloat = .zero
  ///  @State var grayWidth: CGFloat = .zero
  ///  @State var showSecond: Bool = false
  ///
  ///  var body: some View {
  ///    VStack(alignment: .leading) {
  ///      header
  ///        .padding()
  ///      HStack {
  ///        blueView
  ///        if showSecond {
  ///          grayView
  ///        }
  ///      }
  ///    }
  ///    .animation(.default, value: showSecond)
  ///  }
  ///
  ///  var header: some View {
  ///    VStack(alignment: .leading) {
  ///      HStack {
  ///        Text("Blue Width: \(blueWidth)")
  ///        Text("Gray Width: \(grayWidth)")
  ///      }
  ///
  ///      Toggle(isOn: $showSecond) {
  ///        Text("Show Gray View")
  ///      }
  ///    }
  ///  }
  ///
  ///  var blueView: some View {
  ///    Color.blue
  ///      .frame(maxWidth: .infinity, maxHeight: .infinity)
  ///      .actionGeometryChange(value: $blueWidth, .frame(\.width, in: .global))
  ///  }
  ///
  ///  var grayView: some View {
  ///    Color.gray
  ///      .frame(maxWidth: .infinity, maxHeight: .infinity)
  ///      .actionGeometryChange(value: $grayWidth, .frame(\.width, in: .global))
  ///  }
  /// ```
  ///
  /// - Note: Transformer can be run often, if you want to prevent the same value
  /// being sent, ensure you set `updateValueOnlyIfDifferent` to true (default),
  /// **however** keep in mind that you still are processing the updates, even if
  /// you don't get the value update.
  ///
  /// - Parameters:
  ///   - value: The value you'd like to update when there is a geometry change.
  ///   - transformer: The transformer you'd like use to update your chosen value.
  ///   - updateValueOnlyIfDifferent: When true, `value` will only be updated when
  ///     the value is not equal to `value`'s current value.
  public func actionGeometryChange<T: GeometryWatchable>(
    value: Binding<T>,
    _ transformer: GeometryTransformer<T>,
    updateValueOnlyIfDifferent: Bool = true
  ) -> some View {
    modifier(
      ActionGeometryChangeViewModifier(
        value: value,
        transformer: transformer,
        updateValueOnlyIfDifferent: updateValueOnlyIfDifferent
      )
    )
  }
}

#if DEBUG

/// This is here to not deal with the @Previewable warning for #Preview so we can
/// still look at with macOS 13
private struct PreviewView: View {
  @State var blueWidth: CGFloat = .zero
  @State var grayWidth: CGFloat = .zero
  @State var showSecond: Bool = false
  
  var body: some View {
    VStack(alignment: .leading) {
      header
        .padding()
      HStack {
        blueView
        if showSecond {
          grayView
        }
      }
    }
    .animation(.default, value: showSecond)
  }
  
  var header: some View {
    VStack(alignment: .leading) {
      HStack {
        Text("Blue Width: \(blueWidth)")
        Text("Gray Width: \(grayWidth)")
      }
      
      Toggle(isOn: $showSecond) {
        Text("Show Gray View")
      }
    }
  }
  
  var blueView: some View {
    Color.blue
      .frame(maxWidth: .infinity, maxHeight: .infinity)
      .actionGeometryChange(value: $blueWidth, .frame(\.width, in: .global))
  }
  
  var grayView: some View {
    Color.gray
      .frame(maxWidth: .infinity, maxHeight: .infinity)
      .actionGeometryChange(value: $grayWidth, .frame(\.width, in: .global))
  }
}

#Preview {
  PreviewView()
}

#endif
