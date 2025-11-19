// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension GeometryTransformer where T == Bool {
  /// Uses the percent visible and the provided coordinate namespace to determine if the
  /// view is currently visible.
  /// - Parameters:
  ///   - coordinateSpace: The coordinate namespace that we are checking.
  ///   - percent: The percentage the view should be in bounds of the namespace to be considered
  ///     visible.
  public static func isVisible(
    in coordinateSpace: NamedCoordinateSpace,
    percentVisible percent: Double = 0.15
  ) -> GeometryTransformer<T> {
    nonisolated(unsafe) let coordinateSpace = coordinateSpace
    return GeometryTransformer { proxy in
      let frame = proxy.frame(in: coordinateSpace)
      let bounds = proxy.bounds(of: coordinateSpace) ?? .zero
      let intersection = frame.intersection(CGRect(origin: .zero, size: bounds.size))
      let visibleHeight = intersection.size.height
      return (visibleHeight / frame.size.height) > max(0.0, min(percent, 1.0))
    }
  }
}
