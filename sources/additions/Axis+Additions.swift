//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension Axis {

    /// The name of the axis. Intended for development use.
    @inlinable nonisolated
    public var displayName: String {
        switch self {
        case .horizontal: "horizontal"
        case .vertical:   "vertical"
        }
    }

    /// The orthogonal axis.
    @inlinable nonisolated
    public var orthogonal: Self {
        switch self {
        case .horizontal: .vertical
        case .vertical:   .horizontal
        }
    }

    /// A size with a value of `1` along the length of the axis, and `zero` across.
    var unitSize: CGSize {
        switch self {
        case .horizontal: .init(width: CGFloat.one,  height: .zero)
        case .vertical:   .init(width: CGFloat.zero, height: .one)
        }
    }

    /// The edge set corresponding to the axis.
    public var edgeSet: Edge.Set {
        switch self {
        case .horizontal: .horizontal
        case .vertical:   .vertical
        }
    }

}


extension Axis.Set {

    /// The set containing both the horizontal and vertical axes.
    nonisolated
    static let all: Self = [.horizontal, .vertical]

}
