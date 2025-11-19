// Copyright © 2025 Ben Morrison. All rights reserved.

import SwiftUI

extension GeometryTransformer where T == CGRect {
  /// A transformer that will get the frame of the provided coordinate space from the geometry proxy
  /// - Parameter coordinateSpace: The coordinate space that should be used for the bounds
  public static func frame(in coordinateSpace: CoordinateSpace) -> GeometryTransformer<T> {
    nonisolated(unsafe) let coordinateSpace = coordinateSpace
    return GeometryTransformer { $0.frame(in: coordinateSpace) }
  }
  
  /// A transformer that will get the bounds of the provided coordinate space protocol from the geometry proxy
  /// - Parameter coordinateSpace: The coordinate space protocol that should be used for the bounds
  @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
  public static func frame(in coordinateSpace: any CoordinateSpaceProtocol) -> GeometryTransformer<T> {
    nonisolated(unsafe) let coordinateSpace = coordinateSpace
    return GeometryTransformer { $0.frame(in: coordinateSpace) }
  }
}

extension GeometryTransformer where T == CGFloat {
  /// A transformer that will get a keypath from the frame of the provided coordinate space from the geometry proxy
  /// - Parameter coordinateSpace: The coordinate space that should be used for the frame
  public static func frame(_ keyPath: KeyPath<CGRect, CGFloat>, in coordinateSpace: CoordinateSpace) -> GeometryTransformer<T> {
    nonisolated(unsafe) let keyPath = keyPath
    nonisolated(unsafe) let coordinateSpace = coordinateSpace
    return GeometryTransformer { $0.frame(in: coordinateSpace)[keyPath: keyPath] }
  }
  
  /// A transformer that will get a keypath from the frame of the provided coordinate space protocol from the geometry proxy
  /// - Parameter coordinateSpace: The coordinate space protocol that should be used for the frame
  @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
  public static func frame(_ keyPath: KeyPath<CGRect, CGFloat>, in coordinateSpace: any CoordinateSpaceProtocol) -> GeometryTransformer<T> {
    nonisolated(unsafe) let keyPath = keyPath
    nonisolated(unsafe) let coordinateSpace = coordinateSpace
    return GeometryTransformer { $0.frame(in: coordinateSpace)[keyPath: keyPath] }
  }
}
