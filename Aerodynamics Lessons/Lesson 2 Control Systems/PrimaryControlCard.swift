//
//  PrimaryControlCard.swift
//  AeroLab
//
//  Created by Pranav on 08/11/2025.
//

import SwiftUI

struct PrimaryControlCard: View {
    
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"
    @Environment(\.colorScheme) private var colorScheme
    
    
    private var currentPalette: ThemePalette {
        ThemeManager.themes[lessonThemeColor] ?? ThemeManager.themes["default"]!
    }

    private var cardColor: Color {
        colorScheme == .dark ? currentPalette.cardDark : currentPalette.cardLight
    }

    private var textColor: Color {
        colorScheme == .dark ? currentPalette.textDark : currentPalette.textLight
    }
    
    let cardHeight: CGFloat
    private let planeSize: CGFloat = 80

    @State private var selectedArrow: ControlArrow? = nil
    private let generator = UIImpactFeedbackGenerator(style: .light)

    struct ControlArrow: Identifiable, Equatable {
        let id = UUID()
        let label: String
        let color: Color
        let type: ArrowType
        let offset: CGSize
        let size: CGFloat
        let infoText: String
    }

    enum ArrowType { case pitch, roll, yaw }

    private var arrows: [ControlArrow] {
        [
            ControlArrow(
                label: "Pitch",
                color: .blue,
                type: .pitch,
                offset: CGSize(width: planeSize * 1.3, height: 0),
                size: 65,
                infoText: "Pitch: The Pitch Axis is perpendicular to the yaw axis and is parallel to the plane of the wings. The origin is at the centre of mass of the aircraft, and the range of motion is the movement of the nose up or down. This movement is caused by the elevators."
            ),
            ControlArrow(
                label: "Roll",
                color: .orange,
                type: .roll,
                offset: CGSize(width: 0, height: -planeSize * 0.35),
                size: 32,
                infoText: "Roll: The Roll Axis is perpendicular to the other two axis, with the origin at the centre of mass, and the range of motion is an up or down movement of the wing tips of the aircraft. This movement is caused by the ailerons."
            ),
            ControlArrow(
                label: "Yaw",
                color: .green,
                type: .yaw,
                offset: CGSize(width: 0, height: planeSize * 0.85),
                size: 28,
                infoText: "Yaw: The Yaw Axis is defined as the perpendicular to the plane of the wings , with the origin at the aircraft's centre of mass and is towards the bottom of the aircraft. The range of motion on the yaw axis is the movement of the nose from side to side. This movement is caused by the rudder. The first aircraft to demonstrate this movement across all three axes was the Wright Brother's 1902 Glider."
            )
        ]
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(cardColor)
                .onTapGesture { withAnimation { selectedArrow = nil } }

            VStack {
                ZStack {
                    Image(systemName: "airplane")
                        .resizable()
                        .scaledToFit()
                        .frame(width: planeSize, height: planeSize)
                        .rotationEffect(.degrees(-90))
                        .foregroundStyle(textColor)

                    ForEach(arrows) { arrow in
                        VStack(spacing: 4) {
                            // Roll text above arrow
                            if arrow.type == .roll {
                                Text(arrow.label)
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(arrow.color)
                            }

                            arrowShape(for: arrow)
                                .contentShape(Rectangle()) // HITBOX only on arrow
                                .onTapGesture {
                                    generator.impactOccurred()
                                    withAnimation(.spring()) { selectedArrow = arrow }
                                }

                            // Yaw label beneath
                            if arrow.type == .yaw {
                                Text(arrow.label)
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(arrow.color)
                            }
                        }
                        .offset(arrow.offset)
                    }

                    // Pitch label closer to arrow
                    if let pitch = arrows.first(where: { $0.type == .pitch }) {
                        Text(pitch.label)
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(pitch.color)
                            .offset(x: pitch.offset.width + pitch.size / 2 + 5, y: pitch.offset.height)
                    }
                }
                Spacer()
            }
            .padding(.top, 40) // previous 30 + 10 extra

            if let arrow = selectedArrow { infoPanel(for: arrow) }
        }
        .frame(height: cardHeight)
    }

    @ViewBuilder
    func arrowShape(for arrow: ControlArrow) -> some View {
        switch arrow.type {
        case .pitch: PitchArrow(length: arrow.size, color: arrow.color)
        case .roll: RollArcArrow(radius: arrow.size, color: arrow.color)
        case .yaw: YawArcArrow(radius: arrow.size, color: arrow.color)
        }
    }

    @ViewBuilder
    func infoPanel(for arrow: ControlArrow) -> some View {
        GeometryReader {
            geo in
            VStack {
                Spacer()
                VStack(alignment: .leading, spacing: 8) {
                    Text(arrow.label).font(.system(size: 16, weight: .bold))
                    Text(arrow.infoText).font(.system(size: 14))
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .padding(.horizontal, 24)
                .padding(.bottom, geo.screenHeight * 0.025)
            }
        }
    }
}

// PITCH ARROW
struct PitchArrow: View {
    let length: CGFloat
    let color: Color

    var body: some View {
        VStack(spacing: 0) {
            ArrowHead().fill(color).frame(width: 16, height: 12)
            Rectangle().fill(color).frame(width: 6, height: length)
            ArrowHead().fill(color).frame(width: 16, height: 12).rotationEffect(.degrees(180))
        }
    }
}

// ROLL ARC ARROW
struct RollArcArrow: View {
    let radius: CGFloat
    let color: Color

    var body: some View {
        GeometryReader { geo in
            let center = CGPoint(x: geo.size.width/2, y: geo.size.height/2)
            let angles = [200.0, 340.0]

            ZStack {
                Path { p in
                    p.addArc(center: center,
                             radius: radius,
                             startAngle: .degrees(200),
                             endAngle: .degrees(340),
                             clockwise: false)
                }
                .stroke(color, lineWidth: 4)

                ForEach(angles, id: \.self) { angle in
                    let rad = angle * .pi / 180
                    let pos = CGPoint(
                        x: center.x + radius * cos(rad),
                        y: center.y + radius * sin(rad)
                    )
                    ArrowHead()
                        .fill(color)
                        .frame(width: 14, height: 10)
                        .rotationEffect(.degrees(angle + 88))
                        .position(pos)
                }
            }
        }
        .frame(width: radius*2 + 14, height: radius*2 + 14)
    }
}

// YAW ARC ARROW (MIRRORED 180º, final tweaks)
struct YawArcArrow: View {
    let radius: CGFloat
    let color: Color

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            let start = CGPoint(x: w * 0.12, y: h * 0.5)
            let end = CGPoint(x: w * 0.88, y: h * 0.5)
            let control = CGPoint(x: w/2, y: h * 1.0)

            ZStack {
                Path { path in
                    path.move(to: start)
                    path.addQuadCurve(to: end, control: control)
                }
                .stroke(color, lineWidth: 4)

                // Left arrowhead: moved up+right, rotated slightly anticlockwise
                ArrowHead().fill(color)
                    .frame(width: 12, height: 9)
                    .rotationEffect(.degrees(87)) // -3 degrees
                    .position(x: start.x, y: start.y - 3)

                // Right arrowhead: moved right+down
                ArrowHead().fill(color)
                    .frame(width: 13, height: 9)
                    .rotationEffect(.degrees(180))
                    .position(x: end.x + 1, y: end.y + 1)
            }
        }
        .frame(width: radius*2 + 20, height: radius + 20)
    }
}

// ARROWHEAD SHAPE
struct ArrowHead: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            p.closeSubpath()
        }
    }
}

#Preview {
    PrimaryControlCard(cardHeight: 700)
}
