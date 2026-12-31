//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension GeometryReader {

    /// Creates a geometry reader with aligned content.
    ///
    /// Each view in `content` is framed to the geometry proxy size. Alignment guide modifications
    /// act against this frame independently of the other subviews.
    ///
    /// - Parameters:
    ///   - alignment: The guide for aligning the content.
    ///   - content: The content to display.
    public init<AlignedContent: View>(
        alignment: Alignment,
        @ViewBuilder content: @escaping (GeometryProxy) -> AlignedContent
    )
    where Content == FixedFrameGroup<AlignedContent>
    {
        self.init { geometry in
            FixedFrameGroup(alignment: alignment, size: geometry.size) {
                content(geometry)
            }
        }
    }

}


// MARK: - FixedFrameGroup


/// View with a fixed frame size. Use instead of the `frame` modifier when a concrete type is
/// necessary.
///
/// Content is framed with the ``SwiftUICore/View/frame(size:alignment:)`` modifier. When content
/// resolves to multiple views, the frame is applied to each resolved view individually.
///
/// Provides a concrete type for type constraints. When extending initializers of generic types,
/// the generic types **must** be constrained to concrete types know at build time. Modifiers
/// like `frame()` cannot be used directly when those return an opaque `some View`.
public struct FixedFrameGroup<Content>: View where Content: View {
    let alignment: Alignment
    let size: CGSize
    @ViewBuilder let content: Content

    @_documentation(visibility: internal)
    public var body: some View {
        // Frame is applied to each view in content individually.
        content.frame(size: size, alignment: alignment)
    }
}


// MARK: - View Extensions


extension View {

    func geometryReaderOverlay(
        @ViewBuilder content: @escaping (GeometryProxy) -> some View
    ) -> some View {
        self.overlay { GeometryReader(content: content) }
    }

    func geometryReaderOverlay(
        alignment: Alignment,
        @ViewBuilder content: @escaping (GeometryProxy) -> some View
    ) -> some View {
        self.overlay { GeometryReader(alignment: alignment, content: content) }
    }

}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeForcedLayout

}


// MARK: - Previews


#Preview("Default", traits: .spacing(100), PreviewContent.layout) {
    GeometryReader(alignment: .topLeading) { geometry in
        CaptionedRectangle("Fixed Size View", color: .brown, frame: .square(of: 140), traits: .alignment(.outerBottomTrailing))
        CaptionedRectangle("Geometry Size", color: .orange, frame: .size(geometry.size), traits: .displaySize, .alignment(.leading))
    }
    .frame(squareOf: 100)
    .floatingCaption(
        "ToLe GeoRead\nView Frame",
        alignment: .outerLeadingBottom, color: .purple,
        traits: .rotation(.upward), .dividerDashBorder(2)
    )

    GeometryReader(alignment: .bottomTrailing) { geometry in
        CaptionedRectangle("Fixed Size View", color: .brown, frame: .square(of: 140), traits: .alignment(.outerBottomTrailing))
        CaptionedRectangle("Geometry Size", color: .orange, frame: .size(geometry.size), traits: .displaySize, .alignment(.leading))
    }
    .frame(squareOf: 100)
    .floatingCaption(
        "BoTr GeoRead\nView Frame",
        alignment: .outerLeadingBottom, color: .purple,
        traits: .rotation(.upward), .dividerDashBorder(2)
    )

    GeometryReader(alignment: .center) { geometry in
        CaptionedRectangle("Fixed Size View", color: .brown, frame: .square(of: 140), traits: .alignment(.outerBottomTrailing))
        CaptionedRectangle("Geometry Size", color: .orange, frame: .size(geometry.size), traits: .displaySize, .alignment(.leading))
    }
    .frame(squareOf: 100)
    .floatingCaption(
        "Center GeoRead\nView Frame",
        alignment: .outerLeadingBottom, color: .purple,
        traits: .rotation(.upward), .dividerDashBorder(2)
    )
}


#Preview("FixedFrameAlignments", traits: PreviewContent.layout) {
    FixedFrameGroup(alignment: .center, size: .square(of: 100)) {
        Text("First")
        Text("Second")
        .alignmentGuide(.verticalCenter, offsetBy: -15)
    }
    .border(.indigo.secondary, width: 2)

    FixedFrameGroup(alignment: .topLeading, size: .square(of: 100)) {
        Text("First")
        Text("Second")
        .alignmentGuide(.top, insetBy: 15)
    }
    .border(.purple.secondary, width: 2)

    FixedFrameGroup(alignment: .bottomTrailing, size: .square(of: 100)) {
        Text("Outset")
        .alignmentGuide(.bottom, outsetBy: 20)
    }
    .border(.blue.secondary, width: 2)
}


#Preview("FixedFrameGroup", traits: .fixedHeader, PreviewContent.layout) {
    PreviewCaption("""
        `FixedFrameGroup` frames each subview in its own frame.
        """)
    FixedFrameGroup(alignment: .center, size: .square(of: 100)){
        Text("First")
        Text("Second")
    }
    .border(.indigo.secondary, width: 2)

    PreviewCaption("""
        Same behaviour as `Group`.
        """)
    Group {
        Text("First")
        Text("Second")
    }
    .frame(squareOf: 100)
    .border(.red.secondary, width: 2)
}


#Preview("AlignmentGuides", traits: .fixedHeader, PreviewContent.layout) {
    PreviewCaption("""
        Each view in `content` is aligned independently against its frame.
        """)

    GeometryReader(alignment: .top) { geometry in
        Text("First")
            .alignmentGuide(.horizontalCenter, moveTo: .leading)
        Text("Second")
            .alignmentGuide(.top, insetBy: 15)
        Text("Third")
            .alignmentGuide(.horizontalCenter, moveTo: .trailing, offsetBy: 10)
            .alignmentGuide(.top, insetBy: 30)

    }
    .debugAlignmentGuide(horizontal: .center)
    .border(.indigo.secondary, width: 2)

    PreviewCaption("""
        Stock `GeometryReader` does not use alignment guides for its layout.
        """)

    GeometryReader { geometry in
        Text("First")
            .alignmentGuide(.top, insetBy: 15)
        Text("Second")
            .alignmentGuide(.leading, insetBy: 15)
    }
    .border(.indigo.secondary, width: 2)
}


#Preview("Overlays", traits: .fixedHeader, PreviewContent.layout) {

    Rectangle().fill(.quinary)
    .frame(squareOf: 200)
    .geometryReaderOverlay { geometry in
        Text(geometry.size.debugDescription)
    }

    Rectangle().fill(.quinary)
    .frame(squareOf: 200)
    .geometryReaderOverlay(alignment: .center) { geometry in
        Text(geometry.size.debugDescription)
    }

}
