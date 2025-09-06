//
//  TweetCharacterCountUseCaseTests.swift
//  Domain
//
//  Created by Al-attar on 06/09/2025.
//

import XCTest
@testable import Domain

final class TweetCharacterCountUseCaseTests: XCTestCase {

    func test_invokeReturnsComputedCount() async {
        let useCase = TweetCharacterCountUseCase() 
        let count = await useCase.invoke(text: "Hello 😀")
        // "Hello " = 6, "😀" = 2 => 8
        XCTAssertEqual(count, 8)
    }
}
