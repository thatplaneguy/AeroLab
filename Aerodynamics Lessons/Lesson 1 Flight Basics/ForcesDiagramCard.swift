//
//  ForcesDiagramCard.swift
//  AeroLab
//
//  Created by Pranav on 22/10/2025.
//

import SwiftUI

// MARK: - Data Model
struct ArrowInfo: Identifiable, Equatable {
    let id = UUID()
    let label: String
    let color: Color
    let direction: Direction
    let offset: CGSize
    let length: CGFloat
    let overlayTextAboveArrow: Bool
    let infoText: String
}

struct ForcesDiagramCard: View {
    let cardHeight: CGFloat
    private let planeSize: CGFloat = 80
    private let arrowPadding: CGFloat = 30
    private let topPadding: CGFloat = 24
    private let liftExtraSpacing: CGFloat = 12

    @State private var selectedArrow: ArrowInfo? = nil
    private let generator = UIImpactFeedbackGenerator(style: .light)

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
    
    private var arrows: [ArrowInfo] {
        [
            ArrowInfo(
                label: "Lift",
                color: .purple,
                direction: .up,
                offset: CGSize(width: 0, height: -planeSize * 0.6 - 22 - liftExtraSpacing + topPadding),
                length: 60 * 0.7,
                overlayTextAboveArrow: false,
                infoText: "Lift is the upward force that opposes weight. Since the plane is descending, this must mean that the magnitude of the lift force is less than the magnitude of the plane's weight, which is why its altitude decreases. This force can be affected by the plane's pitch and thrust, since in reality these forces don't all act exactly perpendicular to each other (as we have assumed they act perpendicular in order to simplify it)."
            ),
            ArrowInfo(
                label: "Weight",
                color: .red,
                direction: .down,
                offset: CGSize(width: 0, height: planeSize * 0.6 + 22),
                length: 60,
                overlayTextAboveArrow: false,
                infoText: "Weight is the downward force which the plane experiences due to the gravitational field strength of the Earth, and acts throguh the aircraft's centre of gravity. Weight opposes lift and must be counteracted for a sustained flight (for example during takeoff and cruise). The FAA Pilot's Handbook of Aeronautical knowledge provides a more in-depth explaination of these forces."
            ),
            ArrowInfo(
                label: "Thrust",
                color: .green,
                direction: .right,
                offset: CGSize(width: planeSize * 0.75 + arrowPadding, height: 0),
                length: 60 * 0.7,
                overlayTextAboveArrow: true,
                infoText: "Thrust is the forward force produced by the propellor or engine, and to maintain a constant velocity, must be in equilibrium with the drag force opposing it. In our instance, since our plane is landing, the thrust is reduced. This is why the plane slows down. If the thrust component is greater than the drag component, the plane's velocity increases."
            ),
            ArrowInfo(
                label: "Drag",
                color: .cyan,
                direction: .left,
                offset: CGSize(width: -planeSize * 0.75 - arrowPadding, height: 0),
                length: 60,
                overlayTextAboveArrow: true,
                infoText: "Drag is a rearward force caused by the disruption of the airflow by the aircraft itself, and as a general rule, opposes thrust. In our instance, when the plane is landing, the drag force will be greater than the thrust (as shown by the length of the arrow), as the plane is slowing down. When modelling diagrams, we usually use a dot to represent an object."
            )
        ]
    }

    private func arrowFrameWidth(for arrow: ArrowInfo) -> CGFloat {
        switch arrow.direction {
        case .left, .right: return arrow.length + 40
        case .up, .down: return 30
        }
    }

    private func arrowFrameHeight(for arrow: ArrowInfo) -> CGFloat {
        switch arrow.direction {
        case .up, .down: return arrow.length + 20
        case .left, .right: return 30
        }
    }

    var body: some View {
        ZStack {
            // Background tap
            LinearGradient(
                gradient: Gradient(colors: [cardColor.opacity(1), cardColor.opacity(0.9)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .onTapGesture {
                if selectedArrow != nil {
                    withAnimation { selectedArrow = nil }
                }
            }

            // Plane + Arrows
            VStack {
                ZStack {
                    Image(systemName: "airplane")
                        .resizable()
                        .scaledToFit()
                        .frame(width: planeSize, height: planeSize)
                        .shadow(radius: 2)
                        .foregroundStyle(Color.colorGunMetal)

                    ForEach(arrows) { arrow in
                        ZStack {
                            ForceArrow(
                                label: arrow.label,
                                color: arrow.color,
                                direction: arrow.direction,
                                offset: .zero,
                                arrowLength: arrow.length,
                                overlayTextAboveArrow: arrow.overlayTextAboveArrow
                            )
                            .fixedSize() // ensures text doesn't wrap
                        }
                        .frame(
                            width: max(arrowFrameWidth(for: arrow), 60),
                            height: max(arrowFrameHeight(for: arrow), 40)
                        )
                        .contentShape(Rectangle()) // entire arrow + label tappable
                        .offset(arrow.offset)
                        .onTapGesture {
                            generator.impactOccurred()
                            withAnimation { selectedArrow = arrow }
                        }
                    }
                }
                .padding(.top, topPadding)

                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.top, 40)

            // Bottom overlay card
            if let arrow = selectedArrow {
                VStack {
                    Spacer()
                    VStack(alignment: .leading, spacing: 8) {
                        Text(arrow.label)
                            .font(.system(size: 15))
                            .padding(.top, 16)
                            .padding(.horizontal)
                            .foregroundStyle(textColor)
                        Text(arrow.infoText)
                            .font(.system(size: 14))
                            .padding(.horizontal)
                            .padding(.bottom, 16)
                            .foregroundStyle(textColor)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(radius: 8)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 16)
                    .transition(.move(edge: .bottom))
                }
                .animation(.spring(), value: selectedArrow)
            }
        }
        .frame(height: cardHeight)
    }
}

// MARK: - Arrow Direction
enum Direction { case up, down, left, right }

// MARK: - ForceArrow
struct ForceArrow: View {
    let label: String
    let color: Color
    let direction: Direction
    let offset: CGSize
    let arrowLength: CGFloat
    var overlayTextAboveArrow: Bool = false

    var body: some View {
        ZStack {
            Capsule()
                .fill(color.opacity(0.9))
                .frame(
                    width: direction.isHorizontal ? arrowLength : 6,
                    height: direction.isVertical ? arrowLength : 6
                )
                .shadow(color: color.opacity(0.4), radius: 4, x: 0, y: 2)

            ConeArrowHead()
                .fill(color)
                .frame(width: 22, height: 12)
                .rotationEffect(direction.rotation)
                .offset(direction.arrowheadOffset(length: arrowLength / 2 + 3))
                .shadow(color: color.opacity(0.5), radius: 3, x: 0, y: 2)

            // Labels
            if overlayTextAboveArrow && direction.isHorizontal {
                Text(label)
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(color)
                    .shadow(color: .black.opacity(0.15), radius: 1, x: 0, y: 1)
                    .offset(x: direction == .right ? arrowLength / 4 : -arrowLength / 3.2, y: -18)
            } else {
                Text(label)
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundColor(color)
                    .fixedSize() // keeps text on one line
                    .offset(direction.labelOffset(length: arrowLength / 2 + 8))
                    .shadow(color: .black.opacity(0.15), radius: 1, x: 0, y: 1)
            }
        }
        .offset(offset)
    }
}

// MARK: - Direction Extension
private extension Direction {
    var isVertical: Bool { self == .up || self == .down }
    var isHorizontal: Bool { self == .left || self == .right }

    var rotation: Angle {
        switch self {
        case .up: return .degrees(0)
        case .down: return .degrees(180)
        case .left: return .degrees(270)
        case .right: return .degrees(90)
        }
    }

    func arrowheadOffset(length: CGFloat) -> CGSize {
        switch self {
        case .up: return CGSize(width: 0, height: -length)
        case .down: return CGSize(width: 0, height: length)
        case .left: return CGSize(width: -length, height: 0)
        case .right: return CGSize(width: length, height: 0)
        }
    }

    func labelOffset(length: CGFloat) -> CGSize {
        switch self {
        case .up: return CGSize(width: -30, height: -length + 5)
        case .down: return CGSize(width: -40, height: length - 6) // <- changed -5 to +6
        case .left: return CGSize(width: -length / 2, height: -18)
        case .right: return CGSize(width: length / 2, height: -18)
        }
    }

}

// MARK: - Arrowhead Shape
struct ConeArrowHead: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let tip = CGPoint(x: rect.midX, y: rect.minY)
        let leftBase = CGPoint(x: rect.minX + rect.width * 0.2, y: rect.maxY * 0.95)
        let rightBase = CGPoint(x: rect.maxX - rect.width * 0.2, y: rect.maxY * 0.95)
        let controlLeft = CGPoint(x: rect.minX + rect.width * 0.45, y: rect.midY * 0.8)
        let controlRight = CGPoint(x: rect.maxX - rect.width * 0.45, y: rect.midY * 0.8)

        path.move(to: leftBase)
        path.addQuadCurve(to: tip, control: controlLeft)
        path.addQuadCurve(to: rightBase, control: controlRight)
        path.closeSubpath()
        return path
    }
}

// MARK: - Preview
#Preview {
    ForcesDiagramCard(cardHeight: 700)
}
