//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI

import GeometryAdditions


extension Path {

    @inlinable nonisolated
    mutating func moveTo(x: CGFloat, y: CGFloat) {
        self.move(to: .init(x: x, y: y))
    }

    @inlinable nonisolated
    mutating func addLineTo(x: CGFloat, y: CGFloat) {
        self.addLine(to: .init(x: x, y: y))
    }

}


extension Path {

    /// Creates a path containing a rectangle.
    ///
    /// Equivalent to `Path(_:CGRect)` with a labeled parameter.
    @inlinable nonisolated
    public init(rect: CGRect) {
        self.init(rect)
    }

}


// MARK: - Pathable


nonisolated
extension Path: Pathable {

    // FIXME: Recheck if this need documentation.
    public var path: Path { self }

}


extension Path {

    // FIXME: Document.
    nonisolated
    public mutating func addPathable(_ pathable: some Pathable) {
        addPath(pathable.path)
    }

}
