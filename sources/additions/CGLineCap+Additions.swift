//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import CoreGraphics


extension CGLineCap: @retroactive CaseIterable {

    nonisolated
    public static let allCases: [CGLineCap] = [.butt, .round, .square]

}


extension CGLineCap {

    @inlinable nonisolated
    public var displayName: String {
        switch self {
        case .butt:   "butt"
        case .round:  "round"
        case .square: "square"
        @unknown default:
            "unknown"
        }
    }

}
