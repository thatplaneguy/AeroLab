//
//  ForcesAnimationView.swift
//  AeroLab
//
//  Created by Pranav on 19/10/2025.
//

import SwiftUI

struct ForcesAnimationView: View {
    @State private var progress: CGFloat = 0.0
    @State private var replayID = UUID()

    let cardHeight: CGFloat
    private let planeSize: CGFloat = 55
    private let flightDuration: Double = 5.0
    private let grassHeight: CGFloat = 45

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                // sky
                LinearGradient(
                    gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.cyan.opacity(0.3)]),
                    startPoint: .top,
                    endPoint: .bottom
                )

                // clouds
                MovingClouds()

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height

                    let groundY = h - (grassHeight / 2.0) - (planeSize / 2.0)
                    let startY = h * 0.20
                    let peakY = h * 0.05
                    let endY = groundY

                    let t = progress
                    let oneMinusT = (1 - t)

                    let yPos = oneMinusT * oneMinusT * startY
                             + 2 * oneMinusT * t * peakY
                             + t * t * endY

                    let startX = w * 0.08
                    let endX = w * 0.92
                    let xPos = startX + (endX - startX) * t

                    Image(systemName: "airplane")
                        .resizable()
                        .scaledToFit()
                        .frame(width: planeSize, height: planeSize)
                        .foregroundColor(.black)
                        .position(x: xPos, y: yPos)
                        .rotationEffect(.degrees(Double(t) * 6.0 - 3.0))
                        .animation(.linear(duration: flightDuration), value: progress)
                }

                // grass
                VStack {
                    Spacer()
                    Rectangle()
                        .fill(Color.green)
                        .frame(height: grassHeight)
                }
            }
            .frame(height: cardHeight)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(radius: 8)
            .padding(.horizontal, 24)
            .id(replayID) // force SwiftUI to recreate the view on ID change
            .onAppear { startAnimation() }

            // Replay button
            Button {
                replay()
            } label: {
                Text("Replay")
                    .font(.headline)
                    .bold()
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background(Color.colorGunMetal.opacity(0.8))
                    .foregroundColor(Color.white)
                    .cornerRadius(12)
                    .shadow(radius: 3)
            }
            .padding(.top, 8)
        }
        // Reset the animation every time the view appears
        .onAppear {
            replayID = UUID() // forces the ZStack to reload
            progress = 0.0
        }
    }

    private func startAnimation() {
        withAnimation(.none) { progress = 0.0 }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
            withAnimation(.easeInOut(duration: flightDuration)) {
                progress = 1.0
            }
        }
    }

    private func replay() {
        withAnimation(.none) {
            replayID = UUID()
            progress = 0.0
        }
        DispatchQueue.main.async { startAnimation() }
    }
}

// MARK: - Clouds (4 clouds, upper part of sky)
struct MovingClouds: View {
    @State private var moveClouds = false

    var body: some View {
        ZStack {
            ForEach(0..<4) { i in
                Image(systemName: "cloud.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: CGFloat.random(in: 80...130))
                    .foregroundColor(.white.opacity(0.9))
                    .offset(
                        x: moveClouds ? -450 : 450,
                        y: CGFloat(-100 + i * 30)
                    )
                    .animation(
                        .linear(duration: Double.random(in: 12...18))
                        .repeatForever(autoreverses: false),
                        value: moveClouds
                    )
            }
        }
        .onAppear { moveClouds = true }
    }
}


