import XCTest
@testable import LabsMobileCore
final class GamerpicTests:XCTestCase {
    func testBuildsTileKeyFromArchiveURL() throws {
        XCTAssertEqual(try Xbox360Gamerpic.tileKey(fromPicURL:"https://assets.xboxgamer.pics/titles/584108cf/1234.png"),"584108cf0000123400001234")
    }
    func testPadsPicIDAndIgnoresQueryAndTrailingSlash() throws {
        XCTAssertEqual(try Xbox360Gamerpic.tileKey(fromPicURL:"https://assets.xboxgamer.pics/titles/4d5307d6/20004.png/?download=1"),"4d5307d60002000400020004")
    }
    func testKeepsFullLengthPicID() throws {
        XCTAssertEqual(try Xbox360Gamerpic.tileKey(fromPicURL:"https://assets.xboxgamer.pics/titles/584108cf/28004abc.png"),"584108cf28004abc28004abc")
    }
    func testRejectsOverlongPicID() {
        XCTAssertThrowsError(try Xbox360Gamerpic.tileKey(fromPicURL:"https://assets.xboxgamer.pics/titles/584108cf/123456789.png"))
    }
    func testRejectsUnparseableInput() {
        XCTAssertThrowsError(try Xbox360Gamerpic.tileKey(fromPicURL:"1234.png"))
        XCTAssertThrowsError(try Xbox360Gamerpic.tileKey(fromPicURL:""))
    }
}
