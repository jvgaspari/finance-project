// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "CoreKit",
    platforms: [
        .iOS(.v16) // define compatibilidade mínima
    ],
    products: [
        .library(
            name: "CoreKit",
            targets: ["CoreKit"]
        ),
    ],
    dependencies: [
        // Adicione dependências externas aqui se precisar (ex: Alamofire)
    ],
    targets: [
        .target(
            name: "CoreKit",
            path: "Sources"
        ),
        .testTarget(
            name: "CoreKitTests",
            dependencies: ["CoreKit"],
            path: "Tests"
        ),
    ]
)
