//
//  AppTests.swift
//
//
//  Created by Misoservices on 2024-05-21.
//

import XCTest
@testable import MisoGlobalInfo

final class AppTests: XCTestCase {
    func testAppStoreReceipt() throws {
        XCTAssertNil(GlobalInfo.App.appStoreReceipt)
        XCTAssertNil(GlobalInfo.App.appStoreReceiptURL)
    }
    func testBuild() throws {
        XCTAssertNotNil(GlobalInfo.App.buildArchitecture)
    }
    func testBundle() throws {
        XCTAssertNotNil(GlobalInfo.App.bundleVersion)
        XCTAssertNotNil(GlobalInfo.App.bundleIdentifier)
        XCTAssertNotNil(GlobalInfo.App.bundleShortVersion)
        XCTAssertNotEqual(GlobalInfo.App.bundleVersionAsInt, 0)
    }
    func testCopyright() throws {
        XCTAssertNotNil(GlobalInfo.App.copyright)
    }
    func testDisplay() throws {
        XCTAssertNotNil(GlobalInfo.App.displayName)
    }
    func testBools() throws {
        XCTAssertFalse(GlobalInfo.App.isPreview)
        let _ = GlobalInfo.App.isMacCatalyst
        // Only Xcode sets this variable; `swift test` does not.
        XCTAssertEqual(GlobalInfo.App.isRunningTests,
                       ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil)
        let _ = GlobalInfo.App.isiOSOnMac
        let _ = GlobalInfo.App.isMacAppleSiliconNativeCode
        XCTAssertNotNil(GlobalInfo.App.isRosetta)
    }
    func testProcess() throws {
        XCTAssertNotNil(GlobalInfo.App.processPathName)
    }

    func testArguments() throws {
        defer { GlobalInfo.App._argumentsOverride = nil }
        GlobalInfo.App._argumentsOverride = ["/path/app", "-flag", "-key", "value"]
        XCTAssertEqual(GlobalInfo.App.processPathName, "/path/app")
        XCTAssertTrue(GlobalInfo.App.hasArgument("-flag"))
        XCTAssertFalse(GlobalInfo.App.hasArgument("/path/app"))
        XCTAssertFalse(GlobalInfo.App.hasArgument("-missing"))
        XCTAssertEqual(GlobalInfo.App.argumentValue("-key"), "value")
        XCTAssertEqual(GlobalInfo.App.argumentValue("-flag"), "-key")
        XCTAssertNil(GlobalInfo.App.argumentValue("value"))
        XCTAssertNil(GlobalInfo.App.argumentValue("/path/app"))
    }

    func testShortArguments() throws {
        defer { GlobalInfo.App._argumentsOverride = nil }
        for arguments in [[], ["/path/app"], ["/path/app", "-key"]] {
            GlobalInfo.App._argumentsOverride = arguments
            XCTAssertNil(GlobalInfo.App.argumentValue("-key"))
            XCTAssertEqual(GlobalInfo.App.hasArgument("-key"), arguments.count == 2)
        }
    }
}
