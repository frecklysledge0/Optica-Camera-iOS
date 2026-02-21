# Optica - Professional iOS Manual Camera

**Optica** is a high-performance, professional-grade manual camera application meticulously crafted for the iPhone 15 Pro Max.

## The Vision
In an era of heavily processed, computationally altered smartphone photography, Optica restores the mechanical purity of the camera. The vision is to provide photographers with uncompromised, raw access to the iPhone's discrete optical sensors—bypassing the "smart" virtualized lenses that restrict manual exposure and focal control. 

By prioritizing a tactical, robust user interface inspired by industry-leading DSLR and cinema cameras, Optica guarantees that what you dial in is precisely what the sensor captures. No artificial sharpening, no forced HDR merging, and no hidden exposure compensations. Just pure, unadulterated glass and light.

## Key Features
- **Discrete Lens Control**: Explicit hardware hooks for the Ultra Wide (13mm), Wide Angle (24mm), and Telephoto (120mm) physical lenses to circumvent virtual macro-switching and ensure true optical focal lengths.
- **True Manual Exposure**: Real-time manipulation of Shutter Speed (SS) and ISO, mapping directly to `AVCaptureDevice.setExposureModeCustom` with mathematical bounds computed on asynchronous background threads to prevent UI deadlocks.
- **Exposure Compensation (EV)**: Direct target bias scrubbing out to +/- 2.0 EV with instant sensor feedback.
- **Focus Peaking Engine**: A custom, highly performant `CIContext` engine utilizing Core Image `CIFilter.edges` to mathematically isolate high-frequency pixel contrast and inject a highly accurate focal plane overlay in real-time.
- **Raw White Balance**: Manual kelvin color temperature controls (3000K - 8000K) mapping directly to custom `AVCaptureDevice` RGB device gains, with instant fallback to `.continuousAutoWhiteBalance` when decoupled.
- **Uncropped 4:3 Viewport**: Strict `.resizeAspect` configuration ensures you see the entire 48MP sensor readout without any system-level display cropping.

## Technical Architecture
- **Frameworks**: `SwiftUI` UI orchestrator bridging strictly to an advanced `AVFoundation` core.
- **Safety**: Robust background dispatching (`sessionQueue.async`) natively unblocks the iOS Main Thread, allowing UI sliders to scrub flawlessly at 120hz without stuttering the `lockForConfiguration()` camera pipelines.
- **Hardware Profile**: Strictly optimized for `arm64-apple-ios17.0` and the unique physical constraints of the latest generation of Apple Silicon hardware.

## Installation
1. Clone the repository.
2. Open `ManualCameraApp.xcodeproj` in Xcode 15+.
3. Select your physical iPhone 15 Pro Max as the build target.
4. Build and Run (`CMD + R`).

*Note: The app requires a physical device to execute `AVFoundation` hardware APIs and cannot be properly evaluated on the Xcode iOS Simulator.*
