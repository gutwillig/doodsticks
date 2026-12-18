// Layers cutouts into one image, back to front. Used for the Fam Pack photo:
// swift scripts/compose.swift out.png <maroon.png> 700 750 <red-strikes.png> 650 300 <reddies.png> 180 220
// (cutouts are the separate boxes from IMG_6268, positions in pixels from bottom-left)
import CoreImage; import ImageIO; import UniformTypeIdentifiers
let a = CommandLine.arguments  // out, then triples: file x y (back to front)
func load(_ p: String) -> CIImage { CIImage(contentsOf: URL(fileURLWithPath: p))! }
var layers: [(CIImage, CGFloat, CGFloat)] = []
var i = 2
while i + 2 < a.count + 0 && i + 2 <= a.count - 1 { layers.append((load(a[i]), CGFloat(Double(a[i+1])!), CGFloat(Double(a[i+2])!))); i += 3 }
var out = CIImage.empty()
for (img, x, y) in layers { out = img.transformed(by: CGAffineTransform(translationX: x, y: y)).composited(over: out) }
let e = out.extent.insetBy(dx: -40, dy: -40)
out = out.composited(over: CIImage(color: .clear).cropped(to: e)).transformed(by: CGAffineTransform(translationX: -e.minX, y: -e.minY))
let cg = CIContext().createCGImage(out, from: out.extent, format: .RGBA8, colorSpace: CGColorSpace(name: CGColorSpace.sRGB)!)!
let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: a[1]) as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(d, cg, nil); CGImageDestinationFinalize(d)
print(a[1], cg.width, cg.height)
