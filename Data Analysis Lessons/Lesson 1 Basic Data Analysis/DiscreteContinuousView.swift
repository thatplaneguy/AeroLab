//
//  DiscreteContinuousView.swift
//  AeroLab
//
//  Created by Pranav on 22/12/2025.
//

import SwiftUI

struct DiscreteContinuousView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Basic Data Analysis",
            totalScreens: 8,
            currentScreenIndex: 2,
            title: "Discrete & Continous Measurements",
            showCard: true,
            onContinue: {
                path.append("NoiseView")
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                Aircraft motion is continuous. Position, velocity, acceleration, and airflow constantly change with time. However, in reality, we cannot 'continously' record this - there has to be natural steps in which we collect data. 
                This is called sampling. When we record flight data, we take measurements at specific instances in time, such as every 0.1 seconds, or every sensor update. This produces discrete data - a sequence of individual values seperated with gaps. Between these points, the true behaviour is unknown and so we have to infer how the system would behave. 
                
                The sampling rate of the data that we collect is also essential. Important flight events can happen between samples. Rapid events such as stalls, oscillations, or interactions may be completely missed if the data is sampled too slowly. A dataset with a smooth and stable trend could therefore conceal unstable behaviour of the aircraft.
                
                The sampling rate determines how well discrete data approximates continous motion. Whilst higher sampling rates capture more detail, they require more storage and processing. Conversely, lower sampling rates require much simpler analysis but risk losing critical informtation. Choosing a rate that balances realism with practicality is a big compromise.
                
                This idea also applies to simulations. Whilst they are based on continous maths, they are solved (numerically) using discrete timesteps, and if these steps are too large, fast dynamics may be suppressed or erased completely, creating artificially stable results that wouldn't accurately represent real flight. 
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
        DiscreteContinuousView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
