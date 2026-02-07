//
//  ARViewer.swift
//  AeroLab
//
//  Created by Pranav on 28/12/2025.
//

import SwiftUI
import RealityKit
import ARKit
import AVFoundation

struct ARViewer: View {
    let experimentData: ExperimentData
    let customization: GraphCustomizationModel
    let onContinue: () -> Void

    @State private var cameraStatus: AVAuthorizationStatus = .notDetermined

    var body: some View {
        let chart = ChartView(
            experimentData: experimentData,
            customization: customization
        )

        Group {
            switch cameraStatus {
                case .authorized:
                    if isSimulator {
                        // Simulator fallback
                        VStack(spacing: 24) {
                            Image(systemName: "arkit")
                                .font(.system(size: 48))
                                .foregroundColor(.secondary)

                            Text("AR not available on Simulator")
                                .font(.title2)
                                .fontWeight(.semibold)

                            Text("Run this on a real device to view the experiment in AR. Click continue to view your graph in 2D")
                                .multilineTextAlignment(.center)
                                .foregroundColor(.secondary)

                            Button(action: {
                                onContinue()
                            }) {
                                Text("Continue")
                                    .font(.system(size: 18, weight: .heavy))
                                    .foregroundStyle(Color.purple.opacity(0.9)) // dark purple text
                                    .frame(width: 220, height: 52)
                                    .background(
                                        Color.purple.opacity(0.18) // light purple background
                                    )
                                    .clipShape(Capsule())
                                    .shadow(color: Color.purple.opacity(0.35), radius: 6)
                            }

                        }
                    } else {
                        ARChartContainer(
                            model: chart.computedModel,
                            customization: customization,
                            onContinue: onContinue
                        )
                        .edgesIgnoringSafeArea(.all)
                    }

                case .denied, .restricted:
                    VStack(spacing: 28) {

                        Image(systemName: "camera.slash.fill")
                            .font(.system(size: 48))
                            .foregroundColor(.secondary)

                        Text("Camera Access Required")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text("""
        Please allow camera access to view this experiment in AR.
        You can enable camera access in Settings, or skip AR and continue.
        """)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)

                        // Open Settings button
                        Button(action: {
                            if let url = URL(string: UIApplication.openSettingsURLString) {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            Text("Open Settings")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 300, height: 52)
                                .background(Color.colorPurple)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }

                        // Skip AR button
                        Button(action: {
                            onContinue()
                        }) {
                            Text("Skip AR & Continue")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 300, height: 52)
                                .background(Color.colorPurple)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }


                case .notDetermined:
                    VStack(spacing: 20) {
                        ProgressView("Requesting camera permission...")
                        Text("Camera Access Required")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text("Please allow camera access to view this experiment in AR. AR will not work on simulators.")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.secondary)

                        Button("Skip AR & Continue") {
                            onContinue()
                        }
                    }


                @unknown default:
                    EmptyView()
            }
        }
        .onAppear {
            cameraStatus = AVCaptureDevice.authorizationStatus(for: .video)

            if cameraStatus == .notDetermined {
                // Request camera access dynamically
                AVCaptureDevice.requestAccess(for: .video) { granted in
                    DispatchQueue.main.async {
                        cameraStatus = AVCaptureDevice.authorizationStatus(for: .video)
                    }
                }
            }
        }
    }

    private var isSimulator: Bool {
    #if targetEnvironment(simulator)
        return true
    #else
        return false
    #endif
    }

}
