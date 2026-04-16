import SwiftUI
import QuartzCore
import AppKit

// MARK: - SwiftUI Wrapper

struct ConfettiBackground: NSViewRepresentable {
    func makeNSView(context: Context) -> ConfettiNSView {
        ConfettiNSView()
    }

    func updateNSView(_ nsView: ConfettiNSView, context: Context) {}
}

// MARK: - NSView with CAEmitterLayer

final class ConfettiNSView: NSView {
    private var emitter: CAEmitterLayer?

    private let confettiColors: [NSColor] = [
        NSColor(red: 0.95, green: 0.40, blue: 0.27, alpha: 1.0),
        NSColor(red: 1.00, green: 0.78, blue: 0.36, alpha: 1.0),
        NSColor(red: 0.48, green: 0.78, blue: 0.64, alpha: 1.0),
        NSColor(red: 0.30, green: 0.76, blue: 0.85, alpha: 1.0),
        NSColor(red: 0.58, green: 0.39, blue: 0.55, alpha: 1.0),
    ]

    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        wantsLayer = true
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layout() {
        super.layout()
        startConfetti()
    }

    private func startConfetti() {
        emitter?.removeFromSuperlayer()

        let emitterLayer = CAEmitterLayer()
        // macOS: y=0 is bottom, y=height is top. Emit from top.
        emitterLayer.emitterPosition = CGPoint(x: bounds.width / 2, y: bounds.height)
        emitterLayer.emitterShape = .line
        emitterLayer.emitterSize = CGSize(width: bounds.width, height: 1)

        let intensity: Float = 0.5

        emitterLayer.emitterCells = confettiColors.map { color in
            let cell = CAEmitterCell()
            cell.birthRate = 6.0 * intensity
            cell.lifetime = 14.0 * intensity
            cell.lifetimeRange = 0
            cell.velocity = CGFloat(350.0 * intensity)
            cell.velocityRange = CGFloat(80.0 * intensity)
            cell.emissionLongitude = .pi
            cell.emissionRange = .pi
            cell.spin = CGFloat(3.5 * intensity)
            cell.spinRange = CGFloat(4.0 * intensity)
            cell.scaleRange = CGFloat(intensity)
            cell.scaleSpeed = CGFloat(-0.1 * intensity)
            cell.color = color.cgColor
            cell.contents = Self.makeConfettiImage()
            return cell
        }

        layer?.addSublayer(emitterLayer)
        self.emitter = emitterLayer
    }

    private static func makeConfettiImage() -> CGImage? {
        let size = CGSize(width: 9, height: 6)
        let image = NSImage(size: size, flipped: false) { rect in
            NSColor.white.setFill()
            NSBezierPath(roundedRect: rect, xRadius: 1, yRadius: 1).fill()
            return true
        }
        return image.cgImage(forProposedRect: nil, context: nil, hints: nil)
    }
}

// MARK: - Confetti Button

struct ConfettiButtonView: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                ConfettiBackground()
                    .clipShape(RoundedRectangle(cornerRadius: 6))

                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
            }
        }
        .buttonStyle(.plain)
        .frame(height: 44)
    }
}
