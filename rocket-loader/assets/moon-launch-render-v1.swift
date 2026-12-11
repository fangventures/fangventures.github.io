// Copyright © 2026 Fang.Ventures. Austin, TX, USA. All rights reserved.
// Render the AI-created Moon background and transparent rocket as animation frames.
// Usage: swift -module-cache-path /tmp/rocket-swift-cache moon-launch-render-v1.swift ASSET_DIR FRAME_DIR
import Foundation
import CoreGraphics
import ImageIO

let assets = URL(fileURLWithPath: CommandLine.arguments[1])
let output = URL(fileURLWithPath: CommandLine.arguments[2])
try FileManager.default.createDirectory(at: output, withIntermediateDirectories: true)
func load(_ name: String) -> CGImage {
    let source = CGImageSourceCreateWithURL(assets.appendingPathComponent(name) as CFURL, nil)!
    return CGImageSourceCreateImageAtIndex(source, 0, nil)!
}
let background = load("moon-launch-background-v1.png")
let rocket = load("moon-launch-rocket-v1.png").cropping(to: CGRect(x: 235, y: 20, width: 555, height: 1460))!
let width = 384, height = 576, fps = 20, frameCount = 144
let space = CGColorSpaceCreateDeviceRGB()
let canvas = CGRect(x: 0, y: 0, width: width, height: height)
let launchX = 172.0, padY = 132.0, rocketHeight = 213.0
let rocketWidth = rocketHeight * Double(rocket.width) / Double(rocket.height)
func clamp(_ n: Double) -> Double { min(1, max(0, n)) }
func smooth(_ n: Double) -> Double { let v = clamp(n); return v*v*(3-2*v) }
func color(_ r: Double, _ g: Double, _ b: Double, _ a: Double = 1) -> CGColor {
    CGColor(colorSpace: space, components: [r,g,b,a])!
}
func glow(_ c: CGContext, x: Double, y: Double, radius: Double, tint: CGColor) {
    let clear = tint.copy(alpha: 0)!
    let gradient = CGGradient(colorsSpace: space, colors: [tint, clear] as CFArray, locations: [0,1])!
    c.drawRadialGradient(gradient, startCenter: CGPoint(x:x,y:y), startRadius:0,
                        endCenter:CGPoint(x:x,y:y), endRadius:radius, options:[])
}
func ellipse(_ c: CGContext, x: Double, y: Double, w: Double, h: Double, fill: CGColor) {
    c.setFillColor(fill); c.fillEllipse(in:CGRect(x:x-w/2,y:y-h/2,width:w,height:h))
}
func plume(_ c: CGContext, x: Double, y: Double, length: Double, radius: Double, fill: CGColor) {
    let p = CGMutablePath()
    p.move(to:CGPoint(x:x-radius,y:y))
    p.addCurve(to:CGPoint(x:x,y:y-length),control1:CGPoint(x:x-radius*1.2,y:y-length*0.35),control2:CGPoint(x:x-radius*0.24,y:y-length*0.74))
    p.addCurve(to:CGPoint(x:x+radius,y:y),control1:CGPoint(x:x+radius*0.24,y:y-length*0.74),control2:CGPoint(x:x+radius*1.2,y:y-length*0.35))
    p.closeSubpath(); c.addPath(p); c.setFillColor(fill); c.fillPath()
}

for frame in 0..<frameCount {
    let t = Double(frame)/Double(fps)
    let context = CGContext(data:nil, width:width,height:height,bitsPerComponent:8,bytesPerRow:width*4,
                            space:space,bitmapInfo:CGImageAlphaInfo.premultipliedLast.rawValue)!
    let c = context
    c.interpolationQuality = .high
    c.draw(background,in:canvas)
    let ignition = smooth((t-0.65)/0.65)
    let flight = max(0,t-1.55)
    let lift = min(850,flight*flight*47)
    let vibrate = t > 0.7 && t < 2.1 ? sin(t*73)*0.5*ignition : 0
    let x = launchX + vibrate
    let bottom = padY + lift
    let jet = ignition * (1-smooth((t-5.1)/0.4))
    let fireLength = (35 + min(90,flight*40))*(0.94+0.06*sin(t*59))*jet

    // A soft changing engine pool and expanding dust keep the camera locked.
    glow(c,x:launchX,y:padY+5,radius:68,tint:color(1,0.66,0.2,0.4*jet*max(0,1-lift/380)))
    ellipse(c,x:launchX,y:padY-2,w:73*(1+min(1,lift/200)),h:12,fill:color(0.02,0.05,0.10,0.22*max(0,1-lift/260)))
    if jet > 0 {
        glow(c,x:x,y:bottom-18,radius:70,tint:color(1,0.61,0.13,0.28*jet))
        for (offset, scale) in [(-23.0,0.52),(0.0,1.0),(23.0,0.52)] {
            let engineX = x+offset
            let engineY = bottom + (offset == 0 ? 6 : 0)
            plume(c,x:engineX,y:engineY,length:fireLength*scale,radius:10*scale,fill:color(1,0.43,0.13,0.85*jet))
            plume(c,x:engineX,y:engineY+1,length:fireLength*scale*0.79,radius:6.8*scale,fill:color(1,0.81,0.37,jet))
            plume(c,x:engineX,y:engineY+2,length:fireLength*scale*0.52,radius:4.8*scale,fill:color(0.90,0.98,1,jet))
        }
    }

    // Deterministic outward-moving low-gravity dust; no random frame-to-frame jumps.
    for p in 0..<40 {
        let birth = 0.85 + Double(p%10)*0.14
        let age = t-birth
        if age < 0 || age > 4.4 { continue }
        let side = p%2 == 0 ? -1.0 : 1.0
        let speed = 11.0 + Double((p*13)%21)
        let dustX = launchX + side*(12+age*speed)
        let dustY = padY - 4 + age*(7+Double(p%7)) + sin(Double(p)*1.7)*8
        let radius = 5 + age*(3+Double(p%4))
        let opacity = 0.20*smooth(age/0.35)*(1-smooth((age-1.5)/2.9))
        ellipse(c,x:dustX,y:dustY,w:radius*2,h:radius*1.65,fill:color(0.72,0.82,0.88,opacity))
    }
    c.draw(rocket,in:CGRect(x:x-rocketWidth/2,y:bottom,width:rocketWidth,height:rocketHeight))

    // Fade through the same navy at the loop seam. No reverse-flight or hard pop.
    let veil = max(1-smooth(t/0.5),smooth((t-6.3)/0.9))
    c.setFillColor(color(0.025,0.065,0.12,veil));c.fill(canvas)
    let image = c.makeImage()!
    let target = output.appendingPathComponent(String(format:"frame-%03d.png",frame))
    let dest = CGImageDestinationCreateWithURL(target as CFURL,"public.png" as CFString,1,nil)!
    CGImageDestinationAddImage(dest,image,nil)
    precondition(CGImageDestinationFinalize(dest))
    if frame == 20 {
        let poster = CGImageDestinationCreateWithURL(assets.appendingPathComponent("moon-launch-poster-v1.jpg") as CFURL,"public.jpeg" as CFString,1,nil)!
        CGImageDestinationAddImage(poster,image,[kCGImageDestinationLossyCompressionQuality:0.9] as CFDictionary)
        precondition(CGImageDestinationFinalize(poster))
    }
}
print("Rendered \(frameCount) frames at \(fps) fps, \(width)×\(height).")
