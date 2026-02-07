//
//  OnboardingData.swift
//  AeroLab
//
//  Created by Pranav on 28/09/2025.
//

import SwiftUI

@MainActor
let onboardingPages: [OnboardingPage] =
[
    // Welcome Page
    OnboardingPage(
        imageName: "",
        title: "Welcome to AeroLab",
        description: "Explore the skies and understand how flight works, from satellites orbiting Earth to paper planes on your desk.",
        tip: "Use the buttons to navigate.",
        tipIcon: "button.horizontal.top.press",
        tipBackgroundColor: Color(red: 0.95, green: 0.97, blue: 1.0),
        tipIconColor: Color.blue,
        mockupView: AnyView(
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.black)
                
                VStack {
                    Spacer()
                    
                    // Small white plane above earth
                    Image(systemName: "paperplane.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundColor(.white)
                        .padding(.bottom, 10)
                    
                    // Earth at center
                    Image(systemName: "globe.europe.africa.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.blue, Color.green],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                    
                    Spacer()
                }
                .padding(.vertical, 20)
            }
        )
    ),
    
    // Principles Page
    OnboardingPage(
        imageName: "",
        title: "Basic Principles",
        description: "Visualise forces acting on wings and how lift, drag, and weight interact in flight.",
        tip: "Try visualising how forces act on a plane as you read.",
        tipIcon: "lightbulb.fill",
        tipBackgroundColor: Color(red: 0.99, green: 0.95, blue: 0.95),
        tipIconColor: Color.orange,
        mockupView: AnyView(
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)
                
                GeometryReader { geo in
                    let center = CGPoint(x: geo.size.width/2, y: geo.size.height/2)
                    
                    ZStack {
                        // Upwards arrow
                        VStack(spacing: 0) {
                            Triangle()
                                .fill(Color.colorBlue)
                                .frame(width: 10, height: 10)

                            Rectangle()
                                .fill(Color.colorBlue)
                                .frame(width: 6, height: 60)
                        }
                        .position(x: center.x, y: center.y - 40)
                        
                        // Downwards arrow
                        VStack(spacing: 0) {
                            Rectangle()
                                .fill(Color.colorPeach)
                                .frame(width: 6, height: 40)
                            Triangle()
                                .fill(Color.colorPeach)
                                .frame(width: 10, height: 10)
                                .rotationEffect(.degrees(180))
                        }
                        .position(x: center.x, y: center.y + 30)
                        
                        // Dot overlay
                        Circle()
                            .fill(Color.black)
                            .frame(width: 20, height: 20)
                            .position(center)
                        
                        // Label
                        Text("A Simple Force Diagram")
                            .font(.caption.bold())
                            .position(x: center.x, y: center.y + 80)
                            .padding(5)
                            .foregroundStyle(Color.black)
                    }
                }
                .padding()
            }
        )
    ),
    
    // Experiment Page
    OnboardingPage(
        imageName: "",
        title: "Experiment",
        description: "Collect data like mass, span, and distance to see how your designs perform.",
        tip: "Record your results for later analysis.",
        tipIcon: "wand.and.stars",
        tipBackgroundColor: Color(red: 0.94, green: 0.97, blue: 0.94),
        tipIconColor: Color.green,
        mockupView: AnyView(
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)
                    .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 2)
                
                VStack(spacing: 0) {
                    let data: [[String]] = [
                        ["Mass", "Span", "Distance"],
                        ["50", "20", "35"],
                        ["70", "25", "50"],
                        ["90", "30", "65"],
                        ["110", "35", "80"],
                        ["130", "40", "90"]
                    ]
                    
                    ForEach(0..<data.count, id: \.self) { rowIndex in
                        HStack(spacing: 0) {
                            ForEach(0..<data[rowIndex].count, id: \.self) { colIndex in
                                Text(data[rowIndex][colIndex])
                                    .foregroundStyle(Color.black)
                                    .font(rowIndex == 0 ? .caption : .body)
                                    .frame(maxWidth: .infinity)
                                    .padding(6)
                                    .background(rowIndex == 0 ? Color.gray.opacity(0.15) : Color.clear)
                                    .border(Color.gray.opacity(0.5), width: 0.5)
                                    .lineLimit(1) // keep all text on single line
                            }
                        }
                        .opacity(rowIndex == data.count - 1 ? 0.5 : 1)
                    }
                }
                .padding()
            }
            .padding()
        )
    ),
    
    // Analyse Page
    OnboardingPage(
        imageName: "",
        title: "Analyse",
        description: "Plot data, compare designs, and learn how engineers improve efficiency.",
        tip: "Look for trends rather than single results.",
        tipIcon: "chart.line.uptrend.xyaxis",
        tipBackgroundColor: Color(red: 0.95, green: 0.95, blue: 0.99),
        tipIconColor: Color.purple,
        mockupView: AnyView(
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)
                    .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 2)
                
                VStack {
                    GeometryReader { geo in
                        let width = geo.size.width
                        let height = geo.size.height
                        
                        // Sample data points including origin and 3 close to origin
                        let data: [(x: CGFloat, y: CGFloat)] = [
                            (0, 0),
                            (10, 5),
                            (20, 10),
                            (50, 30),
                            (60, 40),
                            (70, 55),
                            (80, 60),
                            (90, 75)
                        ]
                        
                        let maxX: CGFloat = 100
                        let maxY: CGFloat = 80
                        
                        ZStack {
                            // Axes
                            Path { path in
                                path.move(to: CGPoint(x: 40, y: height - 30))
                                path.addLine(to: CGPoint(x: 40, y: 20))
                                
                                path.move(to: CGPoint(x: 40, y: height - 30))
                                path.addLine(to: CGPoint(x: width - 20, y: height - 30))
                            }
                            .stroke(Color.black, lineWidth: 1)
                            
                            // Line graph
                            Path { path in
                                for (index, point) in data.enumerated() {
                                    let xPos = 40 + ((width - 60) * point.x / maxX)
                                    let yPos = (height - 30) - ((height - 50) * point.y / maxY)
                                    
                                    if index == 0 {
                                        path.move(to: CGPoint(x: xPos, y: yPos))
                                    } else {
                                        path.addLine(to: CGPoint(x: xPos, y: yPos))
                                    }
                                }
                            }
                            .stroke(Color.colorBlue, lineWidth: 2)
                            
                            // Points
                            ForEach(0..<data.count, id: \.self) { i in
                                let xPos = 40 + ((width - 60) * data[i].x / maxX)
                                let yPos = (height - 30) - ((height - 50) * data[i].y / maxY)
                                
                                Circle()
                                    .fill(Color.colorPeach)
                                    .frame(width: 8, height: 8)
                                    .position(x: xPos, y: yPos)
                            }
                            
                            // Axis labels
                            Text("Distance (cm)")
                                .font(.caption)
                                .rotationEffect(.degrees(-90))
                                .position(x: 15, y: height / 2)
                                .foregroundStyle(Color.black)
                            
                            Text("Mass (g)")
                                .font(.caption)
                                .position(x: width / 2, y: height - 5)
                                .foregroundStyle(Color.black)
                        }
                    }
                }
                .padding(12)
            }
        )
    ),
    
    // STEM / Career Page
    OnboardingPage(
        imageName: "",
        title: "STEM Pathways",
        description: "Explore careers in aerospace, engineering, and technology.",
        tip: "Find out what your future career will be.",
        tipIcon: "gearshape.fill",
        tipBackgroundColor: Color(red: 0.99, green: 0.97, blue: 0.94),
        tipIconColor: Color.orange,
        mockupView: AnyView(
            VStack(spacing: 12) {
                HStack {
                    Circle()
                        .fill(Color.colorGreen)
                        .frame(width: 12, height: 12)
                    Text("Aerospace Engineer")
                        .font(.caption)
                        .foregroundStyle(Color.black)
                    Spacer()
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.colorGreen.opacity(0.5))
                        .frame(width: 50, height: 4)
                }
                HStack {
                    Circle()
                        .fill(Color.colorPeach)
                        .frame(width: 12, height: 12)
                    Text("Software Engineer")
                        .font(.caption)
                        .foregroundStyle(Color.black)
                    Spacer()
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.colorPeach.opacity(0.5))
                        .frame(width: 50, height: 4)
                }
                HStack {
                    Circle()
                        .fill(Color.colorBlue)
                        .frame(width: 12, height: 12)
                    Text("Data Analyst")
                        .font(.caption)
                        .foregroundStyle(Color.black)
                    Spacer()
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.colorBlue.opacity(0.5))
                        .frame(width: 50, height: 4)
                }
            }
            .padding()
            .background(RoundedRectangle(cornerRadius: 15).fill(Color.white))
            .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 3)
        )
    ),


    // Interests Page (Flat Card, no scrolling)
    OnboardingPage(
        imageName: "",
        title: "Your Interests",
        description: "\nAdjust the sliders to show how interested you are in different STEM fields.",
        tip: "This helps you get the most from AeroLab.",
        tipIcon: "slider.horizontal.3",
        tipBackgroundColor: Color.colorBeigeLight,
        tipIconColor: Color.colorDarkBeige,
        mockupView: AnyView(
            InterestsOnboardingView()
        )
    )

]


struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

@MainActor
struct InterestsOnboardingView: View {
    @State private var localInterests: [String: Double] = ProgressManager.shared.interests

    var body: some View {

        VStack(spacing: 20) {
            Spacer()

            ForEach(Array(localInterests.keys), id: \.self) { interest in
                VStack(alignment: .leading) {
                    Text(interest)
                        .font(.caption.bold())
                        .foregroundColor(.black)

                    HStack {
                        Slider(
                            value: Binding(
                                get: { localInterests[interest]! },
                                set: { newValue in
                                    localInterests[interest] = newValue
                                    Task { @MainActor in
                                        ProgressManager.shared.interests[interest] = newValue
                                    }
                                }
                            ),
                            in: 0...1
                        )
                        .accentColor(Color.colorPeach)

                        Text("\(Int((localInterests[interest]! * 100).rounded()))%")
                            .font(.caption.bold())
                            .foregroundColor(.black)
                            .frame(width: 40, alignment: .trailing)
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 3)
        )
        .padding(.bottom, 20)
    }
}

