//
//  LoggerTests.swift
//  
//
//  Created by Misoservices on 2024-05-21.
//

import XCTest
import OSLog
@testable import MisoGlobalInfo

final class LoggerTests: XCTestCase {
    func testLoggerAppContext() throws {
        Logger.logAppContext()
    }

    func testLog() throws {
        let logger = Logger(category: "LoggerTests")
        logger.log("Test Logging")
    }

    func testLoggerFromFile() throws {
        Logger(file: #file).log("Test Logging")
    }

    func testCategoryFromFile() throws {
        XCTAssertEqual(Logger.category(fromFile: "MisoGlobalInfoTests/LoggerTests.swift"), "LoggerTests")
        XCTAssertEqual(Logger.category(fromFile: "/a/b/My File.swift"), "My File")
        XCTAssertEqual(Logger.category(fromFile: "Plain"), "Plain")
        XCTAssertEqual(Logger.category(fromFile: ""), "No filename")
    }

    func testLogAppContextOnceFromManyThreads() throws {
        DispatchQueue.concurrentPerform(iterations: 8) { _ in
            Logger.logAppContextOnce()
        }
    }
}
