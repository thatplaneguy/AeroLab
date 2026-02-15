//
//  CostView.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct CostView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Manufacturing & Forming",
            totalScreens: 8,
            currentScreenIndex: 6,
            title: "Cost & Application",
            showCard: true,
            onContinue: {
                path.append("MaterialsQuiz2")
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                1. Decision-Making
                Manufacturing cost is the result of a chain of decisions. Every choice influences the final economic outcome. Hence, cost reflects design quality. A poorly designed component increases waste and energy use. In advanced manufacturing, cost is controlled at the design stage instead of the final stages such as assembly.
                
                2. Fixed and Variable Cost 
                Manufacturing systems operate under two primary categories. Fixed costs include expenses that remain constant regardless of output volume, such as machinery, setup, and infrastructure. Variable costs usually scale with production, such as raw material usage, energy consumption and labour per unit.
                
                3. Efficiency
                Efficiency impacts cost through yield, time, and fail rate. A process with high scrap rates increases waste, and longer cycle times limit production capacity.
                
                4. Design Complexity
                Complex parts increase the steps required and can severely increase fail. rates. Tight tolerances require advanced machinery and inspection systems. A new constraint can lead to another point of failure, which can decrease efficiency in the long run.  
                
                5. Lifecycle Analysis
                Manufacturing cost is also seen after production. Durability, maintenance requirements, energy efficiency (if applicable) and recyclability can all influence the total lifecycle cost, and a cheaper production method can result in an increased operational or environmental cost (such as pollution) over time.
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
        CostView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
