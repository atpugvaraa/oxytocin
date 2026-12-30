// swift-tools-version: 5.10
import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "oxytocin",
    platforms: [.macOS(.v13), .iOS(.v15)],
    products: [.library(name: "Oxytocin", targets: ["Oxytocin"])],
    dependencies: [.package(url: "https://github.com/swiftlang/swift-syntax.git", from: "603.0.0")],
    targets: [
        .target(name: "Oxytocin", dependencies: ["Shook", "Hooking"], path: "swift/Oxytocin"),
        .target(name: "Hooking", path: "swift/Hooking"),
        // Shook by Ginsu, MIT: github.com/ginsudev/Shook
        .target(name: "Shook", dependencies: ["ShookMacros"], path: "swift/Shook", exclude: ["LICENSE"]),
        .macro(name: "ShookMacros", dependencies: [
            .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
        ], path: "swift/ShookMacros"),
    ]
)
