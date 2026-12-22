// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "JDTableViewController",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "JDTableViewController", targets: ["JDTableViewController"])
    ],
    dependencies: [
        .package(url: "https://github.com/johannesd/BlocksKit.git", from: "2.2.7"),
        .package(url: "https://github.com/johannesd/JDCategories.git", from: "0.1.2"),
        .package(url: "https://github.com/johannesd/JDUIUpdates.git", from: "0.1.2")
    ],
    targets: [
        .target(
            name: "JDTableViewController",
            dependencies: [
                .product(name: "BlocksKit", package: "BlocksKit"),
                .product(name: "JDCategories", package: "JDCategories"),
                .product(name: "JDUIUpdates", package: "JDUIUpdates")
            ],
            path: ".",
            exclude: ["JDTableViewController.podspec"],
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath("include/JDTableViewController")]
        )
    ]
)
