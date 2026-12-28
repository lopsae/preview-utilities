//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


// `ForEach` implicitly constrains `ValuesCollection `to `RandomAccessCollection`, and `ElementID`
// to `Hashable`, as specified in its struct definition. The constraints in this initializers to
// `RandomAccessCollection` and `Hashable` are not not strictly necessary (the initializers would
// still work without them) but are made implicit for completeness.

// TODO: Can both stacks share a protocol (AxialStack)? to use the same initializer.

// MARK: - HStack


extension HStack {

    /// Creates a horizontal stack that generates its content with the elements of a given
    /// collection, identified through a key path.
    @_spi(ItemStacks)
    public init<ValuesCollection, ElementContent, ElementID>(
        _ collection: ValuesCollection,
        id idKeyPath: KeyPath<ValuesCollection.Element, ElementID>,
        alignment: VerticalAlignment = .center,
        spacing: CGFloat? = nil,
        @ViewBuilder elementContent: @escaping (ValuesCollection.Element) -> ElementContent
    ) where
        ValuesCollection: RandomAccessCollection,
        ElementContent: View,
        ElementID: Hashable,
        Content == ForEach<ValuesCollection, ElementID, ElementContent>
    {
        self.init(alignment: alignment, spacing: spacing) {
            ForEach(collection, id: idKeyPath) { element in
                elementContent(element)
            }
        }
    }


    @_spi(ItemStacks)
    public init<Items, ItemContent>(
        items: Items,
        alignment: VerticalAlignment = .center,
        spacing: CGFloat? = nil,
        @ViewBuilder itemContent: @escaping (Items.Element) -> ItemContent
    ) where
        Items: RandomAccessCollection,
        Items.Element: Hashable,
        ItemContent: View,
        Content == ForEach<Items, Items.Element, ItemContent>
    {
        self.init(alignment: alignment, spacing: spacing) {
            ForEach(items, id: \.self) { item in
                itemContent(item)
            }
        }
    }

}


// MARK: - VStack


extension VStack {

    /// Creates a vertical stack that generates its content with the elements of a given
    /// collection, identified through a key path.
    @_spi(ItemStacks)
    public init<ValuesCollection, ElementContent, ElementID>(
        _ collection: ValuesCollection,
        id idKeyPath: KeyPath<ValuesCollection.Element, ElementID>,
        alignment: HorizontalAlignment = .center,
        spacing: CGFloat? = nil,
        @ViewBuilder elementContent: @escaping (ValuesCollection.Element) -> ElementContent
    ) where
        ValuesCollection: RandomAccessCollection,
        ElementContent: View,
        ElementID: Hashable,
        Content == ForEach<ValuesCollection, ElementID, ElementContent>
    {
        self.init(alignment: alignment, spacing: spacing) {
            ForEach(collection, id: idKeyPath) { element in
                elementContent(element)
            }
        }
    }


    @_spi(ItemStacks)
    public init<Items, ItemContent>(
        items: Items,
        alignment: HorizontalAlignment = .center,
        spacing: CGFloat? = nil,
        @ViewBuilder itemContent: @escaping (Items.Element) -> ItemContent
    ) where
        Items: RandomAccessCollection,
        Items.Element: Hashable,
        ItemContent: View,
        Content == ForEach<Items, Items.Element, ItemContent>
    {
        self.init(alignment: alignment, spacing: spacing) {
            ForEach(items, id: \.self) { item in
                itemContent(item)
            }
        }
    }

}


// MARK: - ZStack


extension ZStack {

    /// Creates a z-axis stack that generates its content with the elements of a given collection,
    /// identified through a key path.
    @_spi(ItemStacks)
    public init<ValuesCollection, ElementContent, ElementID>(
        forEach collection: ValuesCollection,
        id idKeyPath: KeyPath<ValuesCollection.Element, ElementID>,
        alignment: Alignment = .center,
        @ViewBuilder elementContent: @escaping (ValuesCollection.Element) -> ElementContent
    ) where
        ValuesCollection: RandomAccessCollection,
        ElementContent: View,
        ElementID: Hashable,
        Content == ForEach<ValuesCollection, ElementID, ElementContent>
    {
        self.init(alignment: alignment) {
            ForEach(collection, id: idKeyPath) { element in
                elementContent(element)
            }
        }
    }


    @_spi(ItemStacks)
    public init<Items, ItemContent>(
        hashing items: Items,
        alignment: Alignment = .center,
        spacing: CGFloat? = nil,
        @ViewBuilder itemContent: @escaping (Items.Element) -> ItemContent
    ) where
        Items: RandomAccessCollection,
        Items.Element: Hashable,
        ItemContent: View,
        Content == ForEach<Items, Items.Element, ItemContent>
    {
        self.init(alignment: alignment) {
            ForEach(items, id: \.self) { item in
                itemContent(item)
            }
        }
    }

}


// MARK: - Previews


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

}


// MARK: HStack
#Preview("HStack", traits: .headerFooter, PreviewContent.layout) {
    VStack {
        HStack(0...2, id: \.self) { index in
            CaptionedRectangle("Item \(index)", color: .green, frame: .square(of: 80))
        }

        DashedDivider()

        HStack(items: 3...6, spacing: .zero) { index in
            CaptionedRectangle("Item \(index)", color: .green, frame: .square(of: 80))
        }

        DashedDivider()

        HStack((7...9).enumerated(), id: \.offset, alignment: .bottom) { offset, element in
            let height: CGFloat = 80 + 20*offset.asDouble
            CaptionedRectangle("Item \(element)", color: .green, frame: [80, height])
        }
    }
}


// MARK: VStack
#Preview("VStack", traits: .headerFooter, PreviewContent.layout) {
    HStack {
        VStack(0...2, id: \.self) { index in
            CaptionedRectangle("Item \(index)", color: .green, frame: .square(of: 80))
        }

        DashedDivider(axis: .vertical)

        VStack(items: 3...6, spacing: .zero) { index in
            CaptionedRectangle("Item \(index)", color: .green, frame: .square(of: 80))
        }

        DashedDivider(axis: .vertical)

        VStack((7...9).enumerated(), id: \.offset, alignment: .trailing) { offset, element in
            let width: CGFloat = 80 + 20*offset.asDouble
            CaptionedRectangle("Item \(element)", color: .green, frame: [width, 80])
        }
    }
}


// MARK: ZStack
#Preview("ZStack", traits: .headerFooter, PreviewContent.layout) {
    ZStack(forEach: 0...2, id: \.self) { index in
        let length: CGFloat = 60 + 30 * index.asDouble
        CaptionedRectangle(
            "Item \(index)", fill: .green.quaternary,
            frame: .square(of: length)
        )
    }

    DashedDivider()

    ZStack(hashing: 0...3, alignment: .top) { index in
        let length: CGFloat = 60 + 30 * index.asDouble
        CaptionedRectangle(
            "Item \(index)", fill: .green.quaternary,
            frame: .square(of: length)
        )
    }
}
