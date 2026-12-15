// Draws the background of the install window in Rustle.dmg: dusk sky, hills, a gust of leaves
// blowing from the app toward Applications, and a leaf pile along the bottom.
//
//   scripts/make-dmg-background.sh [optional/path/to/preview.png]
//
// The shell wrapper compiles this file together with Sources/Rustle/LeafArt.swift, so the
// leaves are the app's real ones, and writes Resources/DMGBackground.tiff (a 1x + 2x HiDPI TIFF).
// The result is committed; build.sh does not redraw it. Positions here must match build.sh.

import CoreGraphics
import CoreText
import Foundation
import ImageIO
import UniformTypeIdentifiers

// Window content size in points, and where Finder puts the two icon centres (top-left origin).
let W: CGFloat = 660
let H: CGFloat = 420

struct LCG {
    var s: UInt64
    mutating func unit() -> CGFloat {
        s = s &* 6364136223846793005 &+ 1442695040888963407
        return CGFloat(Double(s >> 11) / 9_007_199_254_740_992.0)
    }
    mutating func range(_ a: CGFloat, _ b: CGFloat) -> CGFloat { a + (b - a) * unit() }
}

func rgb(_ r: Int, _ g: Int, _ b: Int, _ a: CGFloat = 1) -> CGColor {
    CGColor(srgbRed: CGFloat(r) / 255, green: CGFloat(g) / 255, blue: CGFloat(b) / 255, alpha: a)
}

func render(scale: CGFloat, leaves: [CGImage]) -> CGImage {
    let space = CGColorSpace(name: CGColorSpace.sRGB)!
    let ctx = CGContext(data: nil, width: Int(W * scale), height: Int(H * scale), bitsPerComponent: 8, bytesPerRow: 0,
                        space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    // Work in top-left point coordinates.
    ctx.scaleBy(x: scale, y: scale)
    ctx.translateBy(x: 0, y: H)
    ctx.scaleBy(x: 1, y: -1)
    ctx.interpolationQuality = .high

    // Sky: indigo at the top, rose-mauve at the horizon (mid-tone behind the icon labels).
    let sky = CGGradient(colorsSpace: space, colors: [rgb(26, 30, 74), rgb(58, 56, 110), rgb(124, 106, 150), rgb(168, 128, 148)] as CFArray,
                         locations: [0, 0.38, 0.72, 1])!
    ctx.drawLinearGradient(sky, start: CGPoint(x: 0, y: 0), end: CGPoint(x: 0, y: 300), options: [.drawsAfterEndLocation])

    // Warm glow behind the gust and behind each icon.
    func glow(_ c: CGPoint, _ r: CGFloat, _ a: CGFloat) {
        let g = CGGradient(colorsSpace: space, colors: [rgb(255, 170, 90, a), rgb(255, 150, 80, 0)] as CFArray, locations: [0, 1])!
        ctx.drawRadialGradient(g, startCenter: c, startRadius: 0, endCenter: c, endRadius: r, options: [])
    }
    glow(CGPoint(x: 330, y: 170), 260, 0.28)
    glow(CGPoint(x: 170, y: 160), 130, 0.22)
    glow(CGPoint(x: 490, y: 160), 130, 0.22)

    // Hills.
    func hill(_ base: CGFloat, _ amp: CGFloat, _ phase: CGFloat, _ color: CGColor) {
        ctx.beginPath()
        ctx.move(to: CGPoint(x: 0, y: H))
        var x: CGFloat = 0
        while x <= W + 4 {
            ctx.addLine(to: CGPoint(x: x, y: base + amp * sin(x / W * 5.0 + phase) + amp * 0.5 * sin(x / W * 11 + phase * 2)))
            x += 4
        }
        ctx.addLine(to: CGPoint(x: W, y: H))
        ctx.closePath()
        ctx.setFillColor(color)
        ctx.fillPath()
    }
    hill(292, 9, 0.4, rgb(92, 84, 138))
    hill(322, 10, 2.0, rgb(72, 66, 118))
    hill(352, 8, 4.1, rgb(52, 48, 92))

    var rng = LCG(s: 0xA07_0017)
    func leaf(_ at: CGPoint, size: CGFloat, angle: CGFloat, alpha: CGFloat = 1, shadow: Bool = false) {
        let img = leaves[Int(rng.unit() * CGFloat(leaves.count)) % leaves.count]
        ctx.saveGState()
        ctx.translateBy(x: at.x, y: at.y)
        ctx.rotate(by: angle)
        ctx.scaleBy(x: 1, y: -1) // the leaf art is y-up
        ctx.setAlpha(alpha)
        if shadow { ctx.setShadow(offset: CGSize(width: 0, height: -1.5), blur: 3, color: rgb(10, 5, 30, 0.35)) }
        ctx.draw(img, in: CGRect(x: -size / 2, y: -size / 2, width: size, height: size))
        ctx.restoreGState()
    }

    // Drifting leaves in the sky, kept clear of the icons and their labels.
    var placed = 0
    while placed < 26 {
        let p = CGPoint(x: rng.range(10, W - 10), y: rng.range(10, 285))
        if (abs(p.x - 170) < 90 || abs(p.x - 490) < 90) && p.y > 60 && p.y < 285 { continue }
        if abs(p.x - 330) < 70 && p.y > 120 && p.y < 230 { continue }
        let far = p.y / 285
        leaf(p, size: rng.range(14, 26) * (0.7 + far * 0.5), angle: rng.range(0, .pi * 2), alpha: 0.75 + far * 0.25, shadow: true)
        placed += 1
    }

    // The gust: a wavy stream of leaves from Rustle to Applications, thin streaks first, leaves on top.
    func trailPoint(_ t: CGFloat, _ lane: CGFloat) -> CGPoint {
        let x = 238 + t * 184
        let y = 168 + lane + sin(t * .pi * 2.2 + lane * 0.05) * (14 + 10 * t) - t * 4
        return CGPoint(x: x, y: y)
    }
    ctx.setLineCap(.round)
    for lane in [-30, -10, 12, 32] as [CGFloat] {
        ctx.beginPath()
        let t0 = rng.range(0, 0.15), t1 = rng.range(0.7, 0.9)
        ctx.move(to: trailPoint(t0, lane))
        var t = t0
        while t <= t1 { ctx.addLine(to: trailPoint(t, lane)); t += 0.02 }
        ctx.setStrokeColor(rgb(255, 225, 190, 0.22))
        ctx.setLineWidth(1.6)
        ctx.strokePath()
    }
    for i in 0..<26 {
        let t = (CGFloat(i) + rng.range(0, 0.8)) / 26
        let lane = rng.range(-34, 36)
        let p = trailPoint(t, lane)
        // Small and faint near the app, bigger and bolder toward Applications; tumbling along the wind.
        let size = 13 + 21 * t + rng.range(-2, 3)
        leaf(p, size: size, angle: -0.9 + t * 4 + rng.range(-1, 1), alpha: 0.5 + 0.5 * min(1, t * 1.5), shadow: true)
    }

    // Leaf pile along the bottom.
    for row in 0..<7 {
        let y = H - 6 + CGFloat(row) * -5.5
        let count = 80 - row * 9
        for _ in 0..<count {
            leaf(CGPoint(x: rng.range(-10, W + 10), y: y + rng.range(-5, 5)), size: rng.range(16, 27), angle: rng.range(0, .pi * 2), shadow: row > 2)
        }
    }

    // Caption, bottom-up so the pile does not touch it.
    let font = CTFontCreateUIFontForLanguage(.emphasizedSystem, 21, nil)!
    let attrs: [CFString: Any] = [kCTFontAttributeName: font, kCTForegroundColorAttributeName: rgb(255, 244, 228)]
    let line = CTLineCreateWithAttributedString(NSAttributedString(string: "Drag Rustle into Applications", attributes: attrs as [NSAttributedString.Key: Any]))
    let bounds = CTLineGetImageBounds(line, ctx)
    ctx.saveGState()
    ctx.setShadow(offset: CGSize(width: 0, height: 1.5), blur: 4, color: rgb(10, 5, 40, 0.6))
    ctx.translateBy(x: (W - bounds.width) / 2 - bounds.minX, y: 345)
    ctx.scaleBy(x: 1, y: -1)
    ctx.textPosition = .zero
    CTLineDraw(line, ctx)
    ctx.restoreGState()

    return ctx.makeImage()!
}

func write(_ image: CGImage, to path: String, type: UTType, dpi: Double) {
    let url = URL(fileURLWithPath: path) as CFURL
    let dest = CGImageDestinationCreateWithURL(url, type.identifier as CFString, 1, nil)!
    CGImageDestinationAddImage(dest, image, [kCGImagePropertyDPIWidth: dpi, kCGImagePropertyDPIHeight: dpi] as CFDictionary)
    guard CGImageDestinationFinalize(dest) else { fatalError("could not write \(path)") }
}

@main struct Main {
    static func main() {
        // args: <dir for the 1x and 2x tiffs> [preview png]
        let args = CommandLine.arguments
        let dir = args[1]
        let sheet = LeafArt.makeSheet(cellPointSize: 40, scale: 3)
        let cellPx = sheet.image.width / Int((1 / sheet.cells[0].rect.width).rounded())
        let leaves: [CGImage] = sheet.cells.compactMap { cell in
            let r = CGRect(x: cell.rect.minX * CGFloat(sheet.image.width), y: (1 - cell.rect.maxY) * CGFloat(sheet.image.height),
                           width: CGFloat(cellPx), height: CGFloat(cellPx))
            return sheet.image.cropping(to: r)
        }
        let one = render(scale: 1, leaves: leaves)
        let two = render(scale: 2, leaves: leaves)
        write(one, to: dir + "/bg.tiff", type: .tiff, dpi: 72)
        write(two, to: dir + "/bg@2x.tiff", type: .tiff, dpi: 144)
        if args.count > 2 { write(two, to: args[2], type: .png, dpi: 144) }
    }
}
