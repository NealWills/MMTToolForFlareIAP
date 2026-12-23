// swift-tools-version:5.9
import PackageDescription

let package = Package(
        name: "MMTToolForFlareIAP",
        platforms: [
                .iOS(.v13)
        ],
        products: [
                .library(name: "MMTToolForFlareIAP", targets: ["MMTToolForFlareIAP"])
        ],
        targets: [
                .target(
                        name: "MMTToolForFlareIAP",
                        path: "MMTToolForFlareIAP/Classes"
                )
        ]
)
