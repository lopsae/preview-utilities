//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import CoreGraphics


extension CGLineCap {

    var displayName: String {
        switch self {
        case .butt:   "butt"
        case .round:  "round"
        case .square: "square"
        @unknown default:
            "unknown"
        }
    }

}


extension CGLineCap: @retroactive CaseIterable {

    public static let allCases: [CGLineCap] = [.butt, .round, .square]

}
