//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension Layout {

    /// Combines mapped views, uniquely identified by each element across updates, into a single
    /// composite view using the layout algorithms of the custom layout container.
    ///
    /// The collection elements must be `Hashable`, since the element itself is used as identifier
    /// of its mapped content.
    ///
    /// - Parameters:
    ///   - items: The collection of hashable items to create map content dynamically.
    ///   - content: The map content builder that creates map content dynamically.
    @_spi(ItemStacks)
    public func callAsFunction<Items, Content>(
        hashing items: Items,
        @ContentBuilder content: @escaping (Items.Element) -> Content
    ) -> some View
    where
        Items: RandomAccessCollection,
        Items.Element: Hashable,
        Content: View
    {
        self {
            ForEach(hashing: items) { element in
                content(element)
            }
        }
    }

}
