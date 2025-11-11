// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "ExpenseKit",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "ExpenseKit",
            targets: ["ExpenseKit"]
        ),
    ],
    dependencies: [
        .package(path: "../CoreKit") // dependência local
    ],
    targets: [
        .target(
            name: "ExpenseKit",
            dependencies: ["CoreKit"],
            path: "Sources"
        ),
        .testTarget(
            name: "ExpenseKitTests",
            dependencies: ["ExpenseKit"]
        )
    ]
)
