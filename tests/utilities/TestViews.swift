//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import PreviewUtilities
import SwiftUI


/// Conveniences views for Snapshot testing.
enum TestViews {

    /// A quinary gray 100x100 square.
    static func quinaryGraySquare(length: CGFloat = 100) -> some View {
        Rectangle()
        .fill(.gray.quinary)
        .frame(squareOf: length)
    }

    static var quinaryGraySquare: some View { quinaryGraySquare() }

    static func quinaryGrayRect(size: CGSize = [120, 20]) -> some View {
        Rectangle()
        .fill(.gray.quinary)
        .frame(size: size)
    }

    @ViewBuilder
    static func quinaryGrayRect(_ traits: ConfigurationTrait<GrayRectConfiguration>...) -> some View {
        let configuration: GrayRectConfiguration = .init(traits: traits)
        Rectangle()
        .fill(.gray.quinary)
        .frame(framing: configuration.framing)
    }

    static func quinaryGrayRect(height: CGFloat) -> some View {
        quinaryGrayRect(.height(height))
    }

    static var quinaryGrayRect: some View { quinaryGrayRect() }

}


extension TestViews {

    struct GrayRectConfiguration: TraitInitializable {
        fileprivate var framing: Framing = [120, 20]
        init() {}
    }

}


extension ConfigurationTrait<TestViews.GrayRectConfiguration> {

    static let empty: Self = .traits([])
    static let expanding: Self = .mutate { configuration in
        configuration.framing.width  = .expanding
        configuration.framing.height = .expanding
    }
    static let expandingWidth: Self = .mutate { $0.framing.width = .expanding }
    static func height(_ newHeight: CGFloat) -> Self {
        .mutate { $0.framing.height = .fixed(newHeight) }
    }

}


extension TestViews {

    /// Rectangle with a graticule drawn around.
    ///
    /// Utility view to setup Paths based on a frame size. The content closure receives spacing
    /// value for the graticule, and the rectangle.
    struct GraticuleRect<Content>: View where Content: View {
        @ViewBuilder var content: (_ graticuleSpacing: CGFloat, _ frame: CGRect) -> Content
        var body: some View {
            let heightSpacing: CGFloat = 8
            let frameSize: CGSize = [120, heightSpacing*3]
            ZStack {
                content(heightSpacing, frameSize.rect())
            }
            .frame(size: frameSize)
            .background(.gray.quinary)
            .edgeGraticule(spacing: 8)
        }
    }

}
