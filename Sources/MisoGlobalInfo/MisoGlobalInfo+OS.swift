//
//  MisoGlobalInfo+OS.swift
//  MisoGlobalInfo
//
//  Created by Michel Donais on 2020-02-25.
//  Copyright © 2019-2023 Misoservices Inc. All rights reserved.
//  [BSL-1.0] This package is Licensed under the Boost Software License - Version 1.0
//

import Foundation

#if os(watchOS)
import WatchKit
#elseif os(macOS)
import IOKit
#else
import UIKit
#endif

public extension GlobalInfo {
    /// Information about the operating system.
    struct OS {
        /// Localized, human-readable system version. Not meant to be parsed.
        public static var localizedVersion: String {
            ProcessInfo.processInfo.operatingSystemVersionString
        }

        /// Major system version.
        public static let majorVersion: Int = {
            ProcessInfo.processInfo.operatingSystemVersion.majorVersion
        }()

        /// Minor system version.
        public static let minorVersion: Int = {
            ProcessInfo.processInfo.operatingSystemVersion.minorVersion
        }()

        /// Patch system version, `nil` when it is zero.
        public static let patchVersion: Int? = {
            let patch = ProcessInfo.processInfo.operatingSystemVersion.patchVersion
            return patch > 0 ? patch : nil
        }()

        #if os(macOS)
        private static func macUuid() -> Data? {
            // https://developer.apple.com/library/archive/releasenotes/General/ValidateAppStoreReceipt/Chapters/ValidateLocally.html
            guard let ethServiceMatching = IOServiceMatching("IOEthernetInterface") as NSMutableDictionary? else {
                return nil
            }
            ethServiceMatching["IOPropertyMatch"] = [ "IOPrimaryInterface" : true ]

            var iterator: io_iterator_t = IO_OBJECT_NULL
            guard IOServiceGetMatchingServices(kIOMainPortDefault,
                                               ethServiceMatching,
                                               &iterator) == KERN_SUCCESS else {
                return nil as Data?
            }

            var result: Data?
            while result == nil,
                  let interface = {
                let next = IOIteratorNext(iterator)
                return next == IO_OBJECT_NULL ? nil : next
            }() {
                var parentService: io_object_t = IO_OBJECT_NULL
                if IORegistryEntryGetParentEntry(interface, kIOServicePlane, &parentService) == KERN_SUCCESS {
                    if let retrievedMacAddress = IORegistryEntryCreateCFProperty(parentService, "IOMACAddress" as CFString, kCFAllocatorDefault, 0) {
                        result = retrievedMacAddress.takeRetainedValue() as? Data
                    }
                    IOObjectRelease(parentService)
                }
                IOObjectRelease(interface)
            }
            IOObjectRelease(iterator)
            return result as Data?
        }
        #endif

        // From Apple documentation:
        // When implementing a system for serving advertisements, use the value in the
        // advertisingIdentifier property of the ASIdentifierManager class instead of this
        // property. Use of that property requires you to follow the guidelines set forth
        // in the class discussion for the proper use of that identifier. For more
        // information, see ASIdentifierManager.
        /// Bytes identifying the device: the 6-byte primary network address on macOS, the 16 bytes of
        /// `identifierForVendor` elsewhere. `nil` when unavailable. Never use it for advertising.
        @available(watchOS 6.2, *)
        public static var uuid: Data? {
            if let cached = uuidCache.value { return cached }
            let computed = computeUuid()
            // A failed lookup (for example before the first unlock) is not remembered: the next read retries.
            if computed != nil { uuidCache.value = computed }
            return computed
        }

        private final class UuidCache: @unchecked Sendable {
            private let lock = NSLock()
            private var stored: Data?
            var value: Data? {
                get { lock.lock(); defer { lock.unlock() }; return stored }
                set { lock.lock(); defer { lock.unlock() }; stored = newValue }
            }
        }
        private static let uuidCache = UuidCache()

        private static func computeUuid() -> Data? {
            #if os(macOS)
            return macUuid()
            #else

            // iOS / watchOS
            #if os(watchOS)
            let vendor = WKInterfaceDevice.current().identifierForVendor
            #else
            // UIDevice is declared MainActor, but this property must stay readable from any isolation:
            // hop to the main thread when needed.
            let read: @MainActor () -> UUID? = { UIDevice.current.identifierForVendor }
            let vendor: UUID? = Thread.isMainThread
                ? MainActor.assumeIsolated(read)
                : DispatchQueue.main.sync { MainActor.assumeIsolated(read) }
            #endif
            return vendor.map { id in withUnsafeBytes(of: id.uuid) { Data($0) } }

            #endif
        }

    }
}
