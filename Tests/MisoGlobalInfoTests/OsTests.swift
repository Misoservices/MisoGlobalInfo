//
//  OsTests.swift
//  
//
//  Created by Misoservices on 2024-05-21.
//

import XCTest
#if canImport(UIKit)
import UIKit
#endif
@testable import MisoGlobalInfo

final class OsTests: XCTestCase {
    func testVersion() throws {
        XCTAssertFalse(GlobalInfo.OS.localizedVersion.isEmpty)
        XCTAssertNotEqual(GlobalInfo.OS.majorVersion, 0)
        let _ = GlobalInfo.OS.minorVersion
        let _ = GlobalInfo.OS.patchVersion
    }

    func testUuid() throws {
        XCTAssertNotNil(GlobalInfo.OS.uuid)
    }

    func testVersionMatchesProcessInfo() throws {
        let version = ProcessInfo.processInfo.operatingSystemVersion
        XCTAssertEqual(GlobalInfo.OS.majorVersion, version.majorVersion)
        XCTAssertEqual(GlobalInfo.OS.minorVersion, version.minorVersion)
        XCTAssertEqual(GlobalInfo.OS.patchVersion ?? 0, version.patchVersion)
    }

    func testUuidLength() throws {
        #if os(macOS)
        XCTAssertEqual(GlobalInfo.OS.uuid?.count, 6)
        #else
        XCTAssertEqual(GlobalInfo.OS.uuid?.count, 16)
        #endif
    }

    #if canImport(UIKit) && !os(watchOS)
    @MainActor
    func testUuidIsIdentifierForVendor() throws {
        let vendor = try XCTUnwrap(UIDevice.current.identifierForVendor)
        XCTAssertEqual(GlobalInfo.OS.uuid, withUnsafeBytes(of: vendor.uuid) { Data($0) })
    }
    #endif
}
