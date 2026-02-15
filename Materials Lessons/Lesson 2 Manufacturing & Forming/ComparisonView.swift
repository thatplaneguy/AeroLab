//
//  ComparisonView.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct ComparisonView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        GeometryReader { geo in
            LessonContainer(
                path: $path,
                projectTitle: "Lesson 2: Manufacturing & Forming",
                totalScreens: 8,
                currentScreenIndex: 2,
                title: "Stress-Strain Comparison",
                showCard: true,
                onContinue: {
                    path.append("ManufacturingCategoriesView")
                },
                onPrevious: {
                    path.removeLast()
                },
                
            ) {
                VStack {
                    ZStack {
                        ManufacturingStressComparison(
                            height: geo.size.height < 800
                            ? geo.size.height * 1.05
                            : geo.size.height * 0.7
                        )
                        .padding(.vertical)
                        .frame(maxWidth: .infinity)
                    }
                    .frame(height: geo.size.height < 800
                           ? geo.size.height * 1.05
                           : geo.size.height * 0.7)
                }
                .padding(.horizontal, -10)

            }
        }
    }
}

#Preview {
    NavigationStack {
        ComparisonView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
