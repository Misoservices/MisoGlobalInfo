//
//  HwTests.swift
//  
//
//  Created by Misoservices on 2024-05-21.
//

import XCTest
@testable import MisoGlobalInfo

final class HwTests: XCTestCase {
    func testSimulator() throws {
        if GlobalInfo.HW.isSimulator {
            XCTAssertNotNil(GlobalInfo.HW.simulatorModelIdentifier)
            XCTAssertNotNil(GlobalInfo.HW.simulatorFamily)
        } else {
            XCTAssertNil(GlobalInfo.HW.simulatorModelIdentifier)
            XCTAssertNil(GlobalInfo.HW.simulatorFamily)
        }
    }

    func testSystem() throws {
        XCTAssertNotNil(GlobalInfo.HW.modelIdentifier)
        XCTAssertNotNil(GlobalInfo.HW.systemFamily)
    }

    func testFamily() throws {
        XCTAssertNotEqual(GlobalInfo.HW.family, .unknown)
    }

    func testFamilyFromModel() throws {
        let expected: [(String, GlobalInfo.HW.Family, String)] = [
            ("AirPods1,1", .airPods, "AirPods"), ("iProd8,1", .airPods, "AirPods"),
            ("AirTag1,1", .airTag, "AirTag"), ("AppleTV5,3", .appleTV, "AppleTV"),
            ("RealityDevice14,1", .appleVision, "AppleVision"), ("AudioAccessory1,1", .homePod, "HomePod"),
            ("Mac14,2", .mac, "Mac"), ("MacBookPro18,1", .mac, "Mac"), ("arm64", .mac, "Mac"),
            ("iPad8,1", .iPad, "iPad"), ("iPhone15,2", .iPhone, "iPhone"), ("iPod9,1", .iPod, "iPod"),
            ("VirtualMac2,1", .mac, "Mac"), ("MacVM1,1", .virtualMachine, "Virtual Machine"),
            ("Watch6,1", .watch, "AppleWatch"), ("Toaster1,1", .unknown, "Unknown")
        ]
        for (model, family, name) in expected {
            XCTAssertEqual(GlobalInfo.HW.Family(from: model), family, model)
            XCTAssertEqual(family.description, name)
        }
        XCTAssertNil(GlobalInfo.HW.Family(from: nil))
    }
}
