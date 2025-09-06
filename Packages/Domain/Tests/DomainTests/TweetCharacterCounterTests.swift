//
//  TweetCharacterCounterTests.swift
//  Domain
//
//  Created by Al-attar on 06/09/2025.
//

import XCTest
@testable import Domain

final class TweetCharacterCounterTests: XCTestCase {

    private var counter: TweetCounterStrategy!

    override func setUp() {
        super.setUp()
        counter = TweetCharacterCounter()
    }

    func test_plainAsciiCountsAsOneEach() {
        // "hello" => 5
        let result = counter.countCharacters(in: "hello")
        XCTAssertEqual(result.count, 5)
        XCTAssertEqual(result.remainingText, "")
    }

    func test_singleURLCountsAs23() {
        let txt = "Check https://example.com now"
        // URL = 23, "Check  " = 6, " now" = 4 => total = 34
        let result = counter.countCharacters(in: txt)
        XCTAssertEqual(result.count, 33)
    }

    func test_multipleURLsEach23() {
        let txt = "a https://a.co b http://b.com"
        // 'a ' = 2, first url=23, ' b ' = 3, second url=23 => total 51
        let result = counter.countCharacters(in: txt)
        XCTAssertEqual(result.count, 51)
    }

    func test_emojiCountsAsTwo() {
        // 😀 = 2
        let result = counter.countCharacters(in: "😀")
        XCTAssertEqual(result.count, 2)
    }

    func test_cjkCountsAsTwoEach() {
        // "你好" (2 CJK characters) => should count as 4
        let result = counter.countCharacters(in: "你好")
        XCTAssertEqual(result.count, 4)
    }

    func test_mixedTextURLAndEmojiCJK() {
        // "Hi " = 3
        // URL = 23
        // space = 1
        // 😀 = 2
        // " " = 1
        // "你" = 2
        // total = 3 + 23 + 1 + 2 + 1 + 2 = 32
        let txt = "Hi https://x.com 😀 你"
        let result = counter.countCharacters(in: txt)
        XCTAssertEqual(result.count, 32)
    }
}
