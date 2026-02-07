//
//  QuadraticModel.swift
//  AeroLab
//
//  Created by Pranav on 30/01/2026.
//

import SwiftUI

struct QuadraticModel: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Forming Conclusions",
            totalScreens: 6,
            currentScreenIndex: 3,
            title: "Quadratic Models",
            showCard: true,
            onContinue: {
                path.append("LogModel")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                A quadratic model describes the relationship between variables in which their effects are not constant. They often take the form ax² + bx + c. Quadratic relationshps are commonly preset when gravity is involved, or when there is an optimum value rather than continuous improvement. Typical examples include projectile range vs launch angle, performance vs mass or wingspan, or lift and stability.
                
                Quadratic models have a turning point, the (either) maximum or minimum point of the curve which tell us what the optimum (or worst) performing point is. We can find this turning point by finding the derivative of the curve and equating it to 0 (when the gradient is 0). 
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
        QuadraticModel(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
