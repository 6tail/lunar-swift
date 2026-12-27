@testable import LunarSwift
import XCTest

final class NineStarTests: XCTestCase {
    func test1() throws {
        let lunar = Solar.fromYmdHms(year: 1985, month: 2, day: 19).lunar
        XCTAssertEqual(lunar.yearNineStar.number, "六")
    }

    func test2() throws {
        let lunar = Solar.fromYmdHms(year: 2022, month: 1, day: 1).lunar
        XCTAssertEqual(lunar.yearNineStar.description, "六白金开阳")
    }

    func test3() throws {
        let lunar = Solar.fromYmdHms(year: 2033, month: 1, day: 1).lunar
        XCTAssertEqual(lunar.yearNineStar.description, "四绿木天权")
    }

    func test4() throws {
        XCTAssertEqual(Solar.fromYmdHms(year: 2024, month: 12, day: 20, hour: 0).lunar.time.nineStar.description, "九紫火隐元")
        XCTAssertEqual(Solar.fromYmdHms(year: 2024, month: 12, day: 21, hour: 0).lunar.time.nineStar.description, "四绿木天权")
        XCTAssertEqual(Solar.fromYmdHms(year: 2024, month: 12, day: 23, hour: 0).lunar.time.nineStar.description, "一白水天枢")
        XCTAssertEqual(Solar.fromYmdHms(year: 2024, month: 12, day: 23, hour: 2).lunar.time.nineStar.description, "二黑土天璇")
        XCTAssertEqual(Solar.fromYmdHms(year: 2025, month: 1, day: 1, hour: 0).lunar.time.nineStar.description, "一白水天枢")
    }
}
