import SwiftUI
import CoreMotion

class MotionManager: ObservableObject {
    private let motionManager = CMMotionManager()
    @Published var pitch: Double = 0.0
    @Published var roll: Double = 0.0
    
    init() {
        if motionManager.isDeviceMotionAvailable {
            motionManager.deviceMotionUpdateInterval = 1.0 / 60.0
            motionManager.startDeviceMotionUpdates(to: .main) { [weak self] data, error in
                guard let data = data else { return }
                self?.pitch = data.attitude.pitch
                self?.roll = data.attitude.roll
            }
        }
    }
}

// Format shutter speed to readable fractions
func formatShutterSpeed(_ duration: Double) -> String {
    if duration >= 1.0 {
        return String(format: "%.1fs", duration)
    } else {
        return String(format: "1/%.0f", 1.0 / duration)
    }
}
