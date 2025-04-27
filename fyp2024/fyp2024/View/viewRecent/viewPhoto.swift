//
//  viewPhoto.swift
//  fyp2024
//
//  Created by HwH on 3/25/25.
//

import Foundation
import SwiftUI
import Photos

struct ViewPhoto: View {
    var placeName: String
    var latitude: String
    var longitude: String
    var imgPath: String
    var date: String
    var time: String
    
    @Environment(\.dismiss) private var dismiss
    @State private var loadedImage: UIImage?
    @State private var showSaveConfirmation = false
    
    var body: some View {
        VStack {
            HStack {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "chevron.backward")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundColor(.indigo)
                }
                .padding()
                
                Spacer()
            }
            
            
            if let image = loadedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .padding()
                    // Add old film filter effects
                    .colorMultiply(Color(red: 0.95, green: 0.9, blue: 0.85)) // Slight sepia tone
                    .contrast(0.9)
                    .brightness(-0.05)
                    .saturation(0.7)
                    .overlay(Color.gray.opacity(0.1)) // Subtle noise/grain
                    .overlay(
                        RadialGradient(
                            gradient: Gradient(colors: [.clear, .black]),
                            center: .center,
                            startRadius: 0,
                            endRadius: min(image.size.width, image.size.height) * 0.5
                        )
                        .opacity(0.3) // Vignette effect
                    )
                    .overlay(
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                Text("\(date) \(time)")
                                    .font(.caption)
                                    .padding(5)
                                    .foregroundColor(.yellow)
                            }
                        }
                        .padding()
                    )
                    .gesture(
                                            LongPressGesture(minimumDuration: 1.0)
                                                .onEnded { _ in
                                                    showSaveConfirmation = true // Show confirmation alert
                                                }
                                        )
                                        .alert(isPresented: $showSaveConfirmation) {
                                            Alert(
                                                title: Text("Save Image"),
                                                message: Text("Do you want to save this image to your photo album?"),
                                                primaryButton: .default(Text("Yes")) {
                                                    if let filteredImage = renderImageWithFilters(from: image) {
                                                        saveImageToPhotoAlbum(image: filteredImage)
                                                    }
                                                },
                                                secondaryButton: .cancel(Text("No"))
                                            )
                                        }
            }
            
            HStack {
                VStack(alignment: .leading) {
                    let latParts = latitude.split(separator: ".")
                    let lonParts = longitude.split(separator: ".")
                    let formattedLatitude = latParts[0] + "." + latParts[1].prefix(3)
                    let formattedLongitude = lonParts[0] + "." + lonParts[1].prefix(3)
                    
                    Text(placeName)
                        .font(.title)
                    Text("Latitude: \(formattedLatitude)")
                    Text("Longitude: \(formattedLongitude)")
                }
                .padding(.leading, 37)
                Spacer()
            }
        }
        .onAppear {
            loadedImage = loadImageFromDocuments(imgPath: imgPath)
        }
    }
    
    private func renderImageWithFilters(from image: UIImage) -> UIImage? {
            let renderer = UIGraphicsImageRenderer(size: image.size)
            
            return renderer.image { context in
                // Draw the original image
                image.draw(at: .zero)
                
                // Apply color multiply (sepia tone)
                let sepiaColor = UIColor(red: 0.95, green: 0.9, blue: 0.85, alpha: 1.0)
                sepiaColor.setFill()
                context.fill(CGRect(origin: .zero, size: image.size), blendMode: .multiply)
                
                // Apply contrast, brightness, saturation (approximation)
                let ciImage = CIImage(image: image)!
                let filter = CIFilter(name: "CIColorControls")!
                filter.setValue(ciImage, forKey: kCIInputImageKey)
                filter.setValue(0.9, forKey: kCIInputContrastKey)
                filter.setValue(-0.05, forKey: kCIInputBrightnessKey)
                filter.setValue(0.7, forKey: kCIInputSaturationKey)
                if let outputImage = filter.outputImage {
                    let context = CIContext()
                    if let cgImage = context.createCGImage(outputImage, from: outputImage.extent) {
                        UIImage(cgImage: cgImage).draw(at: .zero)
                    }
                }
                
                // Apply gray overlay (noise)
                UIColor.gray.withAlphaComponent(0.1).setFill()
                context.fill(CGRect(origin: .zero, size: image.size), blendMode: .overlay)
                
                // Apply vignette (simplified)
                let gradientLayer = CAGradientLayer()
                gradientLayer.frame = CGRect(origin: .zero, size: image.size)
                gradientLayer.colors = [UIColor.clear.cgColor, UIColor.black.cgColor]
                gradientLayer.type = .radial
                gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.5)
                gradientLayer.endPoint = CGPoint(x: 1.0, y: 1.0)
                gradientLayer.opacity = 0.3
                gradientLayer.render(in: context.cgContext)
                
                // Draw date and time
                let attributes: [NSAttributedString.Key: Any] = [
                    .font: UIFont.systemFont(ofSize: 60),
                    .foregroundColor: UIColor.yellow
                ]
                let text = NSAttributedString(string: "\(date) \(time)", attributes: attributes)
                let textSize = text.size()
                text.draw(at: CGPoint(x: image.size.width - textSize.width - 40,
                                    y: image.size.height - textSize.height - 20))
            }
        }
        
        private func saveImageToPhotoAlbum(image: UIImage) {
            PHPhotoLibrary.requestAuthorization { status in
                if status == .authorized {
                    PHPhotoLibrary.shared().performChanges({
                        PHAssetChangeRequest.creationRequestForAsset(from: image)
                    }) { success, error in
                        if success {
                            print("Image saved to photo album with filters")
                        } else if let error = error {
                            print("Error saving image: \(error.localizedDescription)")
                        }
                    }
                } else {
                    print("Photo library access denied")
                }
            }
        }
}

func loadImageFromDocuments(imgPath: String) -> UIImage? {
    guard let documentsDirectory = try? FileManager.default.url(
        for: .documentDirectory,
        in: .userDomainMask,
        appropriateFor: nil,
        create: false
    ) else {
        return nil
    }
    
    let imageURL = documentsDirectory
        .appendingPathComponent("records")
        .appendingPathComponent(imgPath)
        .appendingPathComponent("IMG.png")
    
    do {
        let imageData = try Data(contentsOf: imageURL)
        return UIImage(data: imageData)
    } catch {
        print("Error loading image: \(error.localizedDescription)")
        return nil
    }
}

#Preview {
    ViewPhoto(placeName: "Jumbo Kingdom", latitude: "22.22432", longitude: "22.2223432", imgPath: "imageNanLianGarden", date: "", time: "")
}
