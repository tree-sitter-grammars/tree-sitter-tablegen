import XCTest
import SwiftTreeSitter
import TreeSitterTableGen

final class TreeSitterTableGenTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_tablegen())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading LLVM TableGen grammar")
    }
}
