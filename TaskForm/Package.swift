// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TaskForm",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "TaskForm", targets: ["TaskForm"])
    ],
    targets: [
        .target(name: "TaskForm", resources: [.process("Resources")])
    ]
)
