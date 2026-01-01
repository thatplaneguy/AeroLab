//
//  AirfoilCrossSection.swift
//  AeroLab
//
//  Created by Pranav on 27/10/2025.
//


import SwiftUI

struct AirfoilCrossSection: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("Model of an Airfoil Cross-Section")
                .font(.caption)
                .foregroundStyle(.gray)
                .frame(maxWidth: .infinity)
                .offset(y: -70)
            
            
            ZStack {
                // MARK: Airfoil Fill & Outline
                AirfoilShapeView(closed: true)
                    .fill(Color.colorBeige.opacity(0.3))
                AirfoilShapeView(closed: false)
                    .stroke(Color.colorBeige, lineWidth: 2)
                    .frame(width: 300, height: 120)
                
                // MARK: Airflow Arrows (Top - faster flow / lower pressure)
                
                HStack(spacing: 45) {
                    ForEach(0..<4, id: \.self) { _ in
                        Image(systemName: "arrow.right")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.blue.opacity(0.8))
                    }
                }
                .offset(y: -45)

                // Bottom airflow arrows (slower, more)
                HStack(spacing: 25) {
                    ForEach(0..<7, id: \.self) { _ in
                        Image(systemName: "arrow.right")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.red.opacity(0.8))
                    }
                }
                .offset(y: 40)

                
                // MARK: Pressure Labels
                VStack {
                    Text("Low Pressure")
                        .font(.caption2)
                        .foregroundColor(.blue)
                        .offset(x: 90, y: -35)
                    
                    Spacer()
                    
                    Text("High Pressure")
                        .font(.caption2)
                        .foregroundColor(.red)
                        .offset(x: 90, y: 35)
                }
            }
            .frame(width: 300, height: 150, alignment: .center)
            .contentShape(Rectangle())
            .clipped()

        }
        .padding()
    }
}

// MARK: - Airfoil Shape
struct AirfoilShapeView: Shape {
    var closed: Bool = true
    
    func path(in rect: CGRect) -> Path {
        let chord: CGFloat = rect.width * 0.9
        let originX: CGFloat = rect.minX + rect.width * 0.05
        let originY: CGFloat = rect.midY
        
        let t: CGFloat = 0.12  // thickness (12%)
        let m: CGFloat = 0.02  // camber
        let p: CGFloat = 0.4   // max camber location
        let samples = 60
        
        var upper: [CGPoint] = []
        var lower: [CGPoint] = []
        
        for i in 0...samples {
            let x = CGFloat(i) / CGFloat(samples)
            
            // thickness distribution
            let yt = 5 * t * (0.2969 * sqrt(x)
                              - 0.1260 * x
                              - 0.3516 * pow(x, 2)
                              + 0.2843 * pow(x, 3)
                              - 0.1015 * pow(x, 4))
            
            // camber line
            let yc: CGFloat
            if x < p {
                yc = (m / pow(p, 2)) * (2 * p * x - pow(x, 2))
            } else {
                yc = (m / pow(1 - p, 2)) * ((1 - 2 * p) + 2 * p * x - pow(x, 2))
            }
            
            let dyc_dx = (2 * m / pow(p, 2)) * (p - x)
            let theta = atan(dyc_dx)
            
            let xu = x - yt * sin(theta)
            let yu = yc + yt * cos(theta)
            let xl = x + yt * sin(theta)
            let yl = yc - yt * cos(theta)
            
            upper.append(CGPoint(x: originX + xu * chord,
                                 y: originY - yu * chord))
            lower.append(CGPoint(x: originX + xl * chord,
                                 y: originY - yl * chord))
        }
        
        var path = Path()
        path.addLines(upper)
        path.addLines(lower.reversed())
        if closed { path.closeSubpath() }
        return path
    }
}

#Preview {
    AirfoilCrossSection()
}
