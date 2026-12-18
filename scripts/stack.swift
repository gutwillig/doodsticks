// Stacks three offset copies of a cutout into one image (used for the Fam Pack thumbnail).
// Usage: swift scripts/stack.swift <cutout.png> <output.png>
import CoreImage; import ImageIO; import UniformTypeIdentifiers
let a = CommandLine.arguments
let img = CIImage(contentsOf: URL(fileURLWithPath: a[1]))!
let w = img.extent.width, h = img.extent.height
let dx = w * 0.16, dy = h * 0.16
var out = CIImage(color: .clear).cropped(to: CGRect(x: 0, y: 0, width: w + 2*dx, height: h + 2*dy))
// back to front: top-right, middle, bottom-left
for i in 0..<3 {
    let t = CGAffineTransform(translationX: dx * CGFloat(2 - i), y: dy * CGFloat(2 - i))
    out = img.transformed(by: t).composited(over: out)
}
let cg = CIContext().createCGImage(out, from: out.extent, format: .RGBA8, colorSpace: CGColorSpace(name: CGColorSpace.sRGB)!)!
let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: a[2]) as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(d, cg, nil); CGImageDestinationFinalize(d)
print("wrote \(a[2]) (\(cg.width)x\(cg.height))")
