// swift-tools-version: 6.0
// Kit = the shared layer every prototype builds on.
//   LabCore   — pure Swift (Foundation only). Events, logging, manifests. Builds on Linux too.
//   LabDesign — SwiftUI tokens: colour, space, motion, haptics, press styles.
// Rule: Kit never imports anything from App/ or Prototypes/.
import PackageDescription

let package = Package(
    name: "Kit",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "LabCore", targets: ["LabCore"]),
        .library(name: "LabDesign", targets: ["LabDesign"]),
    ],
    targets: [
        .target(name: "LabCore"),
        .target(name: "LabDesign"),
        .testTarget(name: "LabCoreTests", dependencies: ["LabCore"]),
    ]
)
