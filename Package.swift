// swift-tools-version: 6.2
import PackageDescription
import Foundation

// 本地联调显式启用。发布的仓库和 SwiftPM 的远端检出默认使用 GitHub。
private let packageRoot = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
private let useLocalPackages = FileManager.default.fileExists(
    atPath: packageRoot.appendingPathComponent(".use-local-packages").path
)

private func sharedPackage(_ name: String) -> Package.Dependency {
    if useLocalPackages {
        return .package(path: "../\(name)")
    }
    return .package(url: "https://github.com/Fushanshui-j/\(name).git", branch: "master")
}

let package = Package(
    name: "MKBaseUI",
    platforms: [.iOS(.v16)],
    products: [.library(name: "MKBaseUI", targets: ["MKBaseUI"])],
    dependencies: [
        sharedPackage("MKNavigation"),
        sharedPackage("MKKeyboard"),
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
