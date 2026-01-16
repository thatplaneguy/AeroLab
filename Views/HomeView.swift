//
//  HomeView.swift
//  AeroLab
//
//  Created by Pranav on 29/09/2025.
//

import SwiftUI

struct HomeView: View {
    
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject var progressManager: ProgressManager
    @StateObject var viewModel = ProjectViewModel()

    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"
    
    var palette: ThemePalette {
        ThemeManager.themes[lessonThemeColor]!
    }

    var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }
    var textColor: Color { colorScheme == .dark ? palette.textDark : palette.textLight }
    var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }
    

    

    var body: some View
    {
        GeometryReader
        { geo in
            ScrollView
            {
                VStack(alignment: .leading, spacing: 20)
                {
                    
                    VStack(alignment: .leading, spacing: 8)
                    {
                        Text("AEROLAB")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .textCase(.uppercase)
                            .tracking(1.5)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Text("Home")
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                            .foregroundColor(textColor)
                        
                        Rectangle()
                            .fill(accentColor.opacity(0.4))
                            .frame(width: 50, height: 4)
                            .cornerRadius(2)
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "books.vertical.circle.fill")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(
                                    Color(red: 0.55, green: 0.45, blue: 0.35),   // coffee brown base
                                    Color(red: 0.80, green: 0.70, blue: 0.60)    // beige highlight
                                )
                                .font(.title2)
                            
                            Text("Learning Progress")
                                .font(.headline)
                                .bold()
                                .foregroundColor(textColor)
                        }

                        ProgressView(value: progressManager.totalProgress(using: viewModel.projects))
                            .tint(accentColor)
                            .frame(width: geo.size.width * 0.35)
                        
                        Text("\(Int(progressManager.totalProgress(using: viewModel.projects) * 100))% completed")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)
                    
                   
                    VStack(alignment: .leading, spacing: 8)
                    {
                        HStack
                        {
                            Image(systemName: "pencil.circle.fill")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(
                                    Color(red: 0.35, green: 0.55, blue: 0.45),   // muted sage
                                    Color(red: 0.78, green: 0.90, blue: 0.80)    // pale leaf highlight
                                )
                                .font(.title2)
                            
                            Text("Last Experiment")
                                .font(.headline)
                                .foregroundStyle(textColor)
                        }
                        
                        Text("Paper Airplane Test – 3/5 trials")
                            .font(.subheadline)
                            .foregroundColor(textColor)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)
                    
                    
                    VStack(alignment: .leading, spacing: 8)
                    {
                        HStack
                        {
                            Image(systemName: "star.circle.fill")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(
                                    Color(red: 0.92, green: 0.68, blue: 0.20),
                                    Color(red: 1.00, green: 0.88, blue: 0.58)
                                )
                                .font(.title2)
                            
                            Text("Average Score")
                                .font(.headline)
                                .foregroundStyle(textColor)
                        }
                        
                        let avgScore = progressManager.averageQuizScore()
                        
                        ZStack {
                            
                            Circle()
                                .stroke(
                                    Color.gray.opacity(0.3),
                                    style: StrokeStyle(lineWidth: 10, lineCap: .round)
                                )
                            
                            Circle()
                                .trim(from: 0, to: CGFloat(avgScore))
                                .stroke(
                                    accentColor,
                                    style: StrokeStyle(lineWidth: 10, lineCap: .round)
                                )
                                .rotationEffect(.degrees(-90))
                            
                            Text("\(Int(avgScore * 100))%")
                                .font(.headline)
                                .bold()
                                .foregroundColor(textColor)
                        }
                        .frame(width: 60, height: 60)
                        .padding(.top)

                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)
                    
                   

                    VStack(alignment: .leading, spacing: 8)
                    {
                        HStack {
                            Image(systemName: "flame.circle.fill")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(.yellow, .orange)
                                .font(.title2)

                            Text("Lessons Completed")
                                .font(.headline)
                                .foregroundStyle(textColor)
                        }

                        Button(action: {

                        })
                        {
                            Text("Start Onboarding")
                                .font(.headline)
                                .bold()
                                .foregroundColor(textColor)

                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)
                    
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(ProgressManager.shared)
}
