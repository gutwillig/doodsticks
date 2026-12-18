// Leans a box cutout against the stash bowl cutout (Match Stash photo):
// swift scripts/lean.swift out.png photos/cutouts/match-stash-bowl-only.png <reddies.png> 62 1.25 -230 -20
// args: out bowl box angleDegrees scale x y
import CoreImage; import ImageIO; import UniformTypeIdentifiers; import Foundation
let a = CommandLine.arguments // out bowl box angleDeg scale x y
let bowl = CIImage(contentsOf: URL(fileURLWithPath: a[2]))!
var box = CIImage(contentsOf: URL(fileURLWithPath: a[3]))!
let ang = CGFloat(Double(a[4])!) * .pi / 180, sc = CGFloat(Double(a[5])!)
box = box.transformed(by: CGAffineTransform(scaleX: sc, y: sc).rotated(by: ang))
box = box.transformed(by: CGAffineTransform(translationX: -box.extent.minX + CGFloat(Double(a[6])!), y: -box.extent.minY + CGFloat(Double(a[7])!)))
var out = box.composited(over: bowl)
let e = out.extent.insetBy(dx: -30, dy: -30)
out = out.composited(over: CIImage(color: .clear).cropped(to: e)).transformed(by: CGAffineTransform(translationX: -e.minX, y: -e.minY))
let cg = CIContext().createCGImage(out, from: out.extent, format: .RGBA8, colorSpace: CGColorSpace(name: CGColorSpace.sRGB)!)!
let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: a[1]) as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(d, cg, nil); CGImageDestinationFinalize(d)
