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

    static func quinaryGrayRect(size: CGSize = [120, 20]) -> some View {
        Rectangle()
        .fill(.gray.quinary)
        .frame(size: size)
    }

    static var quinaryGrayRect: some View { quinaryGrayRect() }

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

}


extension TestViews {

    struct GrayRectConfiguration: TraitInitializable {
        fileprivate var framing: Framing = .init(width: 120, height: 20)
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


// MARK: Experimental


/// Experimental structure to represent the possible frame constraints.
/// See also `FrameSize` in `FilledRectangle` for a parallel implementation.
///
/// One difference is that at `FrameSize` expanding is called `unconstrained` since there it is
/// intended to signify the frame is unconstrained, irrelevant of the content.
///
/// Here it is labeled `expanding` since it is assumed the content will be an expanding rect.
private struct Framing {

    enum Length {
        case fixed(CGFloat)
        case expanding

        init(_ value: CGFloat? = nil) {
            if let value {
                self = .fixed(value)
            } else {
                self = .expanding
            }
        }
    }

    var width: Length
    var height: Length

    init(width: CGFloat? = nil, height: CGFloat? = nil) {
        self.width = .init(width)
        self.height = .init(height)
    }
}


private extension View {

    func frame(framing: Framing) -> some View {
        let width: CGFloat? = switch framing.width {
        case .fixed(let length): length
        case .expanding: nil
        }
        let height: CGFloat? = switch framing.height {
        case .fixed(let length): length
        case .expanding: nil
        }
        return self.frame(width: width, height: height)
    }

}

