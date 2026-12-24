//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


@testable import PreviewUtilities

import Testing


struct CollectionAdditionsTests {

    @Test func subscriptWrapping() {
        let array: [String] = ["zero", "one", "two", "three", "four"]

        #expect(array[wrapping: 0] == "zero")
        #expect(array[wrapping: 1] == "one")
        #expect(array[wrapping: 4] == "four")

        #expect(array[wrapping: 5] == "zero")
        #expect(array[wrapping: 7] == "two")
        #expect(array[wrapping: 9] == "four")

        #expect(array[wrapping: 100] == "zero")
        #expect(array[wrapping: 103] == "three")
        #expect(array[wrapping: 104] == "four")

        #expect(array[wrapping: -1] == "four")
        #expect(array[wrapping: -4] == "one")
        #expect(array[wrapping: -100] == "zero")
    }


    @Test func offsetAndDistanceFromStart() {
        let array: [String] = ["zero", "one", "two", "three", "four"]

        let indexOffsetByZero = array.index(startOffsetBy: 0)
        let indexOffsetByTwo  = array.index(startOffsetBy: 2)
        let indexOffsetByFour = array.index(startOffsetBy: 4)
        let indexOffsetByTen  = array.index(startOffsetBy: 10)

        #expect(indexOffsetByZero == 0)
        #expect(indexOffsetByTwo  == 2)
        #expect(indexOffsetByFour == 4)
        #expect(indexOffsetByTen  == 10)

        #expect(array.distance(fromStartTo: indexOffsetByZero) == 0)
        #expect(array.distance(fromStartTo: indexOffsetByTwo)  == 2)
        #expect(array.distance(fromStartTo: indexOffsetByFour) == 4)
        #expect(array.distance(fromStartTo: indexOffsetByTen)  == 10)
    }


    /// Uses an array slice with offset indices.
    @Test func offsetAndDistanceFromStartWithSlice() {
        let slice = Strings.natoPhoneticAlphabet[5..<10]

        let indexOffsetByZero = slice.index(startOffsetBy: 0)
        let indexOffsetByTwo  = slice.index(startOffsetBy: 2)
        let indexOffsetByFour = slice.index(startOffsetBy: 4)
        let indexOffsetByTen  = slice.index(startOffsetBy: 10)

        #expect(indexOffsetByZero == 5)
        #expect(indexOffsetByTwo  == 7)
        #expect(indexOffsetByFour == 9)
        #expect(indexOffsetByTen  == 15)

        #expect(slice.distance(fromStartTo: indexOffsetByZero) == 0)
        #expect(slice.distance(fromStartTo: indexOffsetByTwo)  == 2)
        #expect(slice.distance(fromStartTo: indexOffsetByFour) == 4)
        #expect(slice.distance(fromStartTo: indexOffsetByTen)  == 10)
    }

}
