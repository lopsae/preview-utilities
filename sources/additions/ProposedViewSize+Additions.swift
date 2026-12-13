//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension ProposedViewSize {

    @inlinable nonisolated
    var debugSizeString: String {
        let widthString = width?.formatted(.fractionLength(1)) ?? "nil"
        let heightString = height?.formatted(.fractionLength(1)) ?? "nil"
        return "(w:\(widthString), h:\(heightString))"
    }


    @inlinable nonisolated
    func mappingComponents<E>(
        _ transform: (CGFloat) throws(E) -> CGFloat
    )  throws(E) -> Self
    where E: Error {
        .init(
            width: try width.map(transform),
            height: try height.map(transform)
        )
    }


    @inlinable nonisolated
    var transposed: Self {
        .init(width: height, height: width)
    }

}
