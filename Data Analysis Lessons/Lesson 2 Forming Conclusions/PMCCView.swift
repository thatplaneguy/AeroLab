//
//  PMCCView.swift
//  AeroLab
//
//  Created by Pranav on 30/01/2026.
//

import SwiftUI

struct PMCCView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Forming Conclusions",
            totalScreens: 6,
            currentScreenIndex: 5,
            title: "Product Moment Correlation Coefficient",
            showCard: true,
            onContinue: {
                path.append("DataAnalysisQuiz2")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                The PMCC, Product Moment Correlation Coefficient, r, measures how strongly two variables are linearly related.
                
                R has a value between −1 ≤ r ≤ 1.
                
                As r → 1, the correlation becomes strong positive. As r → -1, there is a strong negative correlation and when r is 0, there is no correlation. 
                
                It is said that if |r| > 0.7, there is a strong correlation, and if {|r| > 0.3 ∩ |r| < 0.7} there is a weak correlation.
                """)
            .font(.system(size: 16, weight: .medium))
            .foregroundStyle(Color.colorGunMetal)
            .multilineTextAlignment(.leading)
            .lineSpacing(5)
            .padding(.vertical, 5)
        }
    }
}

#Preview {
    NavigationStack {
        PMCCView(	
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
