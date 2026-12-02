//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


extension Layout {

    func callAsFunction<Data, Content>(
        hashing items: Data,
        @ContentBuilder content: @escaping (Data.Element) -> Content
    ) -> some View
    where Data: RandomAccessCollection,
          Data.Element: Hashable,
          Content: View
    {
        self {
            ForEach(hashing: items) { element in
                content(element)
            }
        }
    }

}
