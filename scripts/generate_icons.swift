import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

// Generates the app icon PNGs at build time so the repository stays text-only.
let outputDir = "WorldClock/Assets.xcassets/AppIcon.appiconset"
try? FileManager.default.createDirectory(atPath: outputDir, withIntermediateDirectories: true)

func color(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat, _ a: CGFloat = 1) -> CGColor {
    CGColor(red: r, green: g, blue: b, alpha: a)
}

func drawIcon(size: Int) -> CGImage? {
    let n = CGFloat(size)
    guard let ctx = CGContext(
        data: nil,
        width: size,
        height: size,
        bitsPerComponent: 8,
        bytesPerRow: 0,
        space: CGColorSpaceCreateDeviceRGB(),
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return nil }

    // Rounded-square dark background with a vertical gradient.
    let rect = CGRect(x: 0, y: 0, width: n, height: n)
    let path = CGPath(roundedRect: rect, cornerWidth: n * 0.22, cornerHeight: n * 0.22, transform: nil)
    ctx.addPath(path)
    ctx.clip()
    let gradient = CGGradient(
        colorsSpace: CGColorSpaceCreateDeviceRGB(),
        colors: [color(0.08, 0.09, 0.16), color(0.03, 0.04, 0.06)] as CFArray,
        locations: [0, 1]
    )!
    ctx.drawLinearGradient(gradient, start: CGPoint(x: 0, y: n), end: CGPoint(x: 0, y: 0), options: [])

    // Aurora glows.
    ctx.setFillColor(color(0.36, 0.78, 1.0, 0.35))
    ctx.fillEllipse(in: CGRect(x: n * 0.45, y: n * 0.55, width: n * 0.8, height: n * 0.8))
    ctx.setFillColor(color(0.49, 0.36, 1.0, 0.30))
    ctx.fillEllipse(in: CGRect(x: -n * 0.35, y: -n * 0.35, width: n * 0.8, height: n * 0.8))

    let center = CGPoint(x: n / 2, y: n / 2)
    let radius = n * 0.31

    // Glass clock face.
    ctx.setFillColor(color(1, 1, 1, 0.11))
    ctx.fillEllipse(in: CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))
    ctx.setStrokeColor(color(1, 1, 1, 0.35))
    ctx.setLineWidth(max(1, n * 0.008))
    ctx.strokeEllipse(in: CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))

    // Hour ticks.
    for tick in 0..<12 {
        let angle = CGFloat(tick) * .pi / 6
        let inner = radius * 0.86
        let outer = radius * 0.95
        ctx.setStrokeColor(color(1, 1, 1, tick % 3 == 0 ? 0.88 : 0.55))
        ctx.setLineWidth(max(1, n * (tick % 3 == 0 ? 0.012 : 0.008)))
        ctx.setLineCap(.round)
        ctx.move(to: CGPoint(x: center.x + sin(angle) * inner, y: center.y + cos(angle) * inner))
        ctx.addLine(to: CGPoint(x: center.x + sin(angle) * outer, y: center.y + cos(angle) * outer))
        ctx.strokePath()
    }

    func hand(angleDegrees: CGFloat, length: CGFloat, width: CGFloat, stroke: CGColor) {
        let angle = angleDegrees * .pi / 180
        ctx.setStrokeColor(stroke)
        ctx.setLineWidth(max(1, width))
        ctx.setLineCap(.round)
        ctx.move(to: center)
        ctx.addLine(to: CGPoint(x: center.x + sin(angle) * length, y: center.y + cos(angle) * length))
        ctx.strokePath()
    }

    hand(angleDegrees: 305, length: radius * 0.55, width: n * 0.030, stroke: color(1, 1, 1))
    hand(angleDegrees: 60, length: radius * 0.78, width: n * 0.022, stroke: color(1, 1, 1, 0.94))
    hand(angleDegrees: 200, length: radius * 0.85, width: n * 0.010, stroke: color(0.36, 0.78, 1.0))

    let pin = n * 0.028
    ctx.setFillColor(color(1, 1, 1))
    ctx.fillEllipse(in: CGRect(x: center.x - pin, y: center.y - pin, width: pin * 2, height: pin * 2))

    return ctx.makeImage()
}

for size in [16, 32, 64, 128, 256, 512, 1024] {
    guard let image = drawIcon(size: size) else { continue }
    let url = URL(fileURLWithPath: "\(outputDir)/icon_\(size).png")
    guard let destination = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil) else { continue }
    CGImageDestinationAddImage(destination, image, nil)
    CGImageDestinationFinalize(destination)
}
print("App icons generated in \(outputDir)")
