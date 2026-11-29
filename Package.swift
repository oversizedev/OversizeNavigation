// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import Foundation
import PackageDescription

let commonDependencies: [PackageDescription.Package.Dependency] = [
    .package(url: "https://github.com/hmlongco/Navigator.git", .upToNextMajor(from: "2.0.2")),
]

let remoteDependencies: [PackageDescription.Package.Dependency] = commonDependencies + [
    .package(url: "https://github.com/oversizedev/OversizeUI.git", .upToNextMajor(from: "3.21.0")),
    .package(url: "https://github.com/oversizedev/OversizeCore.git", .upToNextMajor(from: "1.3.0")),
    .package(url: "https://github.com/oversizedev/OversizeLocalizable.git", .upToNextMajor(from: "1.5.0")),
    .package(url: "https://github.com/oversizedev/OversizeResources.git", .upToNextMajor(from: "2.0.0")),
]

let localDependencies: [PackageDescription.Package.Dependency] = commonDependencies + [
    .package(name: "OversizeUI", path: "\(NSHomeDirectory())/Developer/Packages/OversizeUI"),
    .package(name: "OversizeCore", path: "\(NSHomeDirectory())/Developer/Packages/OversizeCore"),
    .package(name: "OversizeLocalizable", path: "\(NSHomeDirectory())/Developer/Packages/OversizeLocalizable"),
    .package(name: "OversizeResources", path: "\(NSHomeDirectory())/Developer/Packages/OversizeResources"),
]

let localPackagesDirectory = URL(fileURLWithPath: NSHomeDirectory())
    .appendingPathComponent("Developer/Packages", isDirectory: true)
    .resolvingSymlinksInPath()
let manifestParentDirectory = URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent()
    .deletingLastPathComponent()
    .resolvingSymlinksInPath()
let isLocalDev = manifestParentDirectory.path == localPackagesDirectory.path
    && FileManager.default.fileExists(atPath: localPackagesDirectory.appendingPathComponent("OversizeCore").path)
let dependencies: [PackageDescription.Package.Dependency] = isLocalDev ? localDependencies : remoteDependencies

let package = Package(
    name: "OversizeNavigation",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
        .watchOS(.v10),
        .visionOS(.v2),
    ],
    products: [
        .library(
            name: "OversizeNavigation",
            targets: ["OversizeNavigation"]
        ),
    ],
    dependencies: dependencies,
    targets: [
        .target(
            name: "OversizeNavigation",
            dependencies: [
                .product(name: "OversizeUI", package: "OversizeUI"),
                .product(name: "NavigatorUI", package: "Navigator"),
                .product(name: "OversizeCore", package: "OversizeCore"),
                .product(name: "OversizeLocalizable", package: "OversizeLocalizable"),
                .product(name: "OversizeResources", package: "OversizeResources"),
            ]
        ),
        .testTarget(
            name: "OversizeNavigationTests",
            dependencies: ["OversizeNavigation"]
        ),
    ]
)
