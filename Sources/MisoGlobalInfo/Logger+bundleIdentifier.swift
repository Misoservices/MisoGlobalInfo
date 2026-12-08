//
//  Logger+bundleIdentifier.swift
//  MisoGlobalInfo
//
//  Created by Michel Donais on 2020-12-24.
//  Copyright © 2019-2023 Misoservices Inc. All rights reserved.
//  [BSL-1.0] This package is Licensed under the Boost Software License - Version 1.0
//


import os
import Foundation

@available(macOS 11.0, iOS 14.0, watchOS 7.0, tvOS 14.0, *)
public extension Logger {
    /// Creates a logger whose subsystem is the main bundle identifier.
    /// - Parameter category: The logger category.
    init(category: String) {
        self.init(subsystem: GlobalInfo.App.bundleIdentifier ?? "No bundleIdentifier",
                  category: category)
    }
    /// Creates a logger whose category is the file name without its extension.
    /// - Parameter file: Usually `#file`.
    init(file: String /* = #file */) {
        self.init(category: Self.category(fromFile: file))
    }

    /// The file name of `file` without its extension, "No filename" when empty.
    /// Works for paths with spaces, which `URL(string:)` rejects.
    static func category(fromFile file: String) -> String {
        let name = ((file as NSString).lastPathComponent as NSString).deletingPathExtension
        return name.isEmpty ? "No filename" : name
    }

    /// Logs one info line describing the app, its build, the hardware and the system.
    static func logAppContext() {
        let logger = Logger(category: "GlobalInfo")
        let patchVersionString: String?
        if let patchVersion = GlobalInfo.OS.patchVersion {
            patchVersionString = ".\(patchVersion)"
        } else {
            patchVersionString = nil
        }
        logger.info("""
        \(GlobalInfo.App.displayName ?? GlobalInfo.App.processPathName ?? "[no process info]", privacy: .public) \
        \(GlobalInfo.App.bundleShortVersion ?? "[no version]", privacy: .public) \
        (\(GlobalInfo.App.bundleVersionAsInt, privacy: .public)) \
        (\(GlobalInfo.App.buildArchitecture ?? "[Unknown architecture]", privacy: .public)\
        \(GlobalInfo.App.isRunningTests ? ", XCTest" : "", privacy: .public)\
        \(GlobalInfo.App.isPreview ? ", Preview" : "", privacy: .public)\
        \(GlobalInfo.App.isMacCatalyst ? ", Mac Catalyst" : "", privacy: .public)\
        \((GlobalInfo.App.isRosetta ?? false) ? ", Rosetta" : "", privacy: .public)) \
        on \(GlobalInfo.HW.isSimulator ? "Simulated " : "", privacy: .public)\
        \(GlobalInfo.HW.family, privacy: .public) \
        [\(GlobalInfo.HW.modelIdentifier ?? "Unknown model", privacy: .public)] \
        running OS \(GlobalInfo.OS.localizedVersion, privacy: .public) \
        [\(GlobalInfo.OS.majorVersion, privacy: .public)\
        .\(GlobalInfo.OS.minorVersion, privacy: .public)\
        \(patchVersionString ?? "", privacy: .public)]
        """)
    }

    // A lazy static is initialized exactly once, whatever the thread.
    private static let appContextLogged: Void = logAppContext()

    /// Calls `logAppContext()` the first time only. Safe to call from any thread.
    static func logAppContextOnce() {
        _ = appContextLogged
    }
}
