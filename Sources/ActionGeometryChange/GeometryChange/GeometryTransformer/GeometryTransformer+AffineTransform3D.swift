// Copyright © 2025 Ben Morrison. All rights reserved.

#if os(visionOS)
import SwiftUI
import Spatial

extension Transformer where T == AffineTransform3D? {
  /// A transformer that will get the AffineTransform3D if there is one from the geometry proxy
  /// - Parameter coordinateSpace: The coordinate space you want the AffineTransform3D for.
  public static func transform(in coordinateSpace: any CoordinateSpaceProtocol) -> Transformer<T> {
    nonisolated(unsafe) let coordinateSpace = coordinateSpace
    return Transformer { $0.transform(in: coordinateSpace) }
  }
}
#endif
