import AppKit
import FlutterMacOS

/// Verbindet die von Pigeon generierte Schnittstelle (`AppIconsApi.g.swift`, Quelle:
/// `pigeons/app_icons_api.dart`) mit `NSWorkspace`.
///
/// Die Methode ist `async` und nicht an den MainActor gebunden, läuft also auf dem
/// globalen Executor – das Icon-Rendering blockiert den Main Thread nicht.
final class AppIconsChannel: AppIconsHostApi {
  init(binaryMessenger: FlutterBinaryMessenger) {
    AppIconsHostApiSetup.setUp(binaryMessenger: binaryMessenger, api: self)
  }

  // MARK: - AppIconsHostApi

  func getAppIcon(appPath: String, size: Int64) async throws -> FlutterStandardTypedData? {
    guard size > 0, FileManager.default.fileExists(atPath: appPath) else { return nil }
    let pixels = Int(size)
    let icon = NSWorkspace.shared.icon(forFile: appPath)

    guard
      let context = CGContext(
        data: nil, width: pixels, height: pixels, bitsPerComponent: 8, bytesPerRow: 0,
        space: CGColorSpace(name: CGColorSpace.sRGB)!,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
    else { return nil }

    // NSGraphicsContext ist thread-lokal, daher ist das Zeichnen hier abseits des Main Threads ok.
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(cgContext: context, flipped: false)
    icon.draw(in: NSRect(x: 0, y: 0, width: pixels, height: pixels))
    NSGraphicsContext.restoreGraphicsState()

    guard let cgImage = context.makeImage(),
      let png = NSBitmapImageRep(cgImage: cgImage).representation(using: .png, properties: [:])
    else { return nil }

    return FlutterStandardTypedData(bytes: png)
  }
}
