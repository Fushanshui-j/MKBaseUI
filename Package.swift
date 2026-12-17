// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MKBaseUI",
    platforms: [.iOS(.v16)],
    products: [.library(name: "MKBaseUI", targets: ["MKBaseUI"])],
    dependencies: [
        .package(url: "https://github.com/Fushanshui-j/MKNavigation.git", branch: "master"),
        .package(url: "https://github.com/Fushanshui-j/MKKeyboard.git", branch: "master"),
        .package(url: "https://github.com/Fushanshui-j/MKSupport.git", branch: "master"),
        .package(url: "https://github.com/SnapKit/SnapKit.git", from: "6.0.0"),
        .package(url: "https://github.com/pujiaxin33/JXPagingView.git", from: "2.1.3")
    ],
    targets: [
        .target(name: "MKBaseUI", dependencies: [
            .product(name: "MKNavigation", package: "MKNavigation"),
            .product(name: "MKKeyboard", package: "MKKeyboard"),
            .product(name: "MKSupport", package: "MKSupport"),
            .product(name: "SnapKit", package: "SnapKit"),
            .product(name: "JXPagingView", package: "JXPagingView")
        ])
    ]
)
