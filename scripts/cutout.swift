// Removes the background from a photo using macOS's built-in subject detection (Vision).
// Usage: swift scripts/cutout.swift <input-image> <output.png>
// Writes a transparent PNG cropped to the subject, with a little padding.
import Foundation
import Vision
import CoreImage
import ImageIO
import UniformTypeIdentifiers

let args = CommandLine.arguments
guard args.count == 3 else {
    FileHandle.standardError.write("usage: cutout.swift <input> <output.png>\n".data(using: .utf8)!)
    exit(2)
}
let inURL = URL(fileURLWithPath: args[1])
let outURL = URL(fileURLWithPath: args[2])

guard let input = CIImage(contentsOf: inURL, options: [.applyOrientationProperty: true]) else {
    print("could not read \(inURL.path)"); exit(1)
}

let request = VNGenerateForegroundInstanceMaskRequest()
let handler = VNImageRequestHandler(ciImage: input)
try handler.perform([request])
guard let result = request.results?.first, !result.allInstances.isEmpty else {
    print("no subject found in \(inURL.lastPathComponent)"); exit(1)
}

let buffer = try result.generateMaskedImage(ofInstances: result.allInstances, from: handler, croppedToInstancesExtent: true)
let cut = CIImage(cvPixelBuffer: buffer)

// Add padding around the subject (4% of the longer side).
let pad = max(cut.extent.width, cut.extent.height) * 0.04
let canvas = cut.extent.insetBy(dx: -pad, dy: -pad)
let clear = CIImage(color: .clear).cropped(to: canvas)
let padded = cut.composited(over: clear).transformed(by: CGAffineTransform(translationX: -canvas.minX, y: -canvas.minY))

let ctx = CIContext()
guard let cg = ctx.createCGImage(padded, from: padded.extent, format: .RGBA8, colorSpace: CGColorSpace(name: CGColorSpace.sRGB)!) else {
    print("render failed"); exit(1)
}
guard let dest = CGImageDestinationCreateWithURL(outURL as CFURL, UTType.png.identifier as CFString, 1, nil) else {
    print("cannot write \(outURL.path)"); exit(1)
}
CGImageDestinationAddImage(dest, cg, nil)
CGImageDestinationFinalize(dest)
print("wrote \(outURL.path) (\(cg.width)x\(cg.height))")
