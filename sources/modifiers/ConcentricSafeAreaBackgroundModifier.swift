//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


/// Pads the modified content and draws behind it a `ConcentricRectangle` that extends into the
/// content safe area.
///
/// The background is padded once to allow the background to contour around the device edges. The
/// content is padded twice to separate from the views edge and from the padded background. All
/// these paddings can be controlled separately thought the view's properties.
///
/// Used to contain preview elements with the same visual style as the header and footer produced by
/// `HeaderFooterPreviewModifier`.
struct ConcentricSafeAreaBackgroundModifier<S: ShapeStyle>: ViewModifier {

    /// Shape style to fill the `ConcentricRectagle` background.
    let fill: S

    /// Set of edges where content is padded to separate from the `ConcentricRectangle` background
    /// edge.
    let contentPaddingEdges: Edge.Set

    /// Set of edges where content is padded to separate from the edges of the view.
    let safeAreaPaddingEdges: Edge.Set

    /// Set of edges where the background `ConcentricRectangle` is padded from the edge of content,
    /// extending into the safe-areas.
    let backgroundPaddingEdges: Edge.Set

    func body(content: Content) -> some View {
        content
        // Padding from the background edge (which is itself padded from the view's edge).
        .padding(contentPaddingEdges)
        // Padding from the edge of the view.
        .padding(safeAreaPaddingEdges)
        .background {
            ConcentricRectangle(minimumConcentricRadius: HeaderFooterContainer.minimumConcentricRadius)
                .fill(fill)
                .padding(backgroundPaddingEdges)
                .ignoresSafeArea()
        }
    }

}


extension View {

    func concentricSafeAreaBackground(
        fill: some ShapeStyle,
        contentPaddingEdges: Edge.Set = .all,
        safeAreaPaddingEdges: Edge.Set = .all,
        backgroundPaddingEdges: Edge.Set = .all,
    ) -> some View {
        let backgroundModifier = ConcentricSafeAreaBackgroundModifier(
            fill: fill,
            contentPaddingEdges: contentPaddingEdges,
            safeAreaPaddingEdges: safeAreaPaddingEdges,
            backgroundPaddingEdges: backgroundPaddingEdges
        )
        return modifier(backgroundModifier)
    }


    func concentricSafeAreaBackground(
        fill: some ShapeStyle,
        paddingEdges: Edge.Set
    ) -> some View {
        let backgroundModifier = ConcentricSafeAreaBackgroundModifier(
            fill: fill,
            contentPaddingEdges: paddingEdges,
            safeAreaPaddingEdges: .all,
            backgroundPaddingEdges: paddingEdges
        )
        return modifier(backgroundModifier)
    }

}


// MARK: - Previews


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

    static let backgroundFill: some ShapeStyle = .pink.tertiary

}


#Preview("Default", traits: PreviewContent.layout) {
    Text("Along top safe area")
        .expandingWidthFrame()
        .debugGeometry()
        .concentricSafeAreaBackground(fill: PreviewContent.backgroundFill)
        .debugGeometry()

    VisibleSpacer()

    Text("Not adyacent to safe areas")
        .expandingWidthFrame()
        .debugGeometry()
        .concentricSafeAreaBackground(fill: PreviewContent.backgroundFill)
        .debugGeometry()

    VisibleSpacer()

    Text("Along bottom safe area")
        .expandingWidthFrame()
        .debugGeometry()
        .concentricSafeAreaBackground(fill: PreviewContent.backgroundFill)
        .debugGeometry()
}


#Preview("Paddings", traits: PreviewContent.layout) {
    VStack {
        Text("Content top padding removed")
        Text("Content along the top safe area usually needs only the default top padding.")
            .font(.caption)
    }
    .expandingWidthFrame()
    .debugGeometry()
    .concentricSafeAreaBackground(
        fill: PreviewContent.backgroundFill,
        contentPaddingEdges: .not(.top))
    .debugGeometry()

    VisibleSpacer()

    Text("Surrounded by safe areas")
        .expandingWidthFrame()
        .debugGeometry()
        .concentricSafeAreaBackground(
            fill: PreviewContent.backgroundFill,
            contentPaddingEdges: .vertical,
            backgroundPaddingEdges: .horizontal)
        .debugGeometry()
        .safeAreaPadding(100)

    VisibleSpacer()

    VStack {
        Text("Along bottom safe area")
        Text("Content along the bottom safe area usually needs only the default bottom padding.")
            .font(.caption)
        Text("However, in macOS this leaves the content touching the bottom of the background.")
            .font(.caption)
    }
    .expandingWidthFrame()
    .debugGeometry()
    .concentricSafeAreaBackground(
        fill: PreviewContent.backgroundFill,
        contentPaddingEdges: .not(.bottom))
    .debugGeometry()
}


#Preview("Adyacent", traits: PreviewContent.layout) {
    Text("Adyacent content above")
        .expandingWidthFrame()
        .debugGeometry()
        .concentricSafeAreaBackground(
            fill: PreviewContent.backgroundFill,
            paddingEdges: .not(.bottom))
        .debugGeometry()

    Text("Content with default paddings")
        .expandingWidthFrame()
        .concentricSafeAreaBackground(fill: PreviewContent.backgroundFill)

    VStack {
        Text("Adyacent content below")
        Text("Paddings in content adyacent to other backgrounds can be modified to keep consistent spacing")
            .font(.caption)
    }
    .expandingWidthFrame()
    .debugGeometry()
    .concentricSafeAreaBackground(
        fill: PreviewContent.backgroundFill,
        paddingEdges: .not(.top))
    .debugGeometry()
}


#Preview("HeaderFooter", traits: PreviewContent.layout) {
    VStack {
        Text("Header")
        Text("In iOS, since it does have a safe area, all content paddings are removed to allow the header to hug the top.")
            .font(.caption)
    }
    .expandingWidthFrame()
    .debugGeometry()
    .concentricSafeAreaBackground(
        fill: PreviewContent.backgroundFill,
        contentPaddingEdges: .not(.top),
        safeAreaPaddingEdges: .not(.top))
    .debugGeometry()

    VisibleSpacer()

    VStack {
        Text("Footer")
        Text("In iOS, since it does have a safe area, all content paddings are removed to allow the footer to hug the bottom.")
            .font(.caption)
    }
    .expandingWidthFrame()
    .debugGeometry()
    .concentricSafeAreaBackground(
        fill: PreviewContent.backgroundFill,
        contentPaddingEdges: .not(.bottom),
        safeAreaPaddingEdges: .not(.bottom))
    .debugGeometry()
}
