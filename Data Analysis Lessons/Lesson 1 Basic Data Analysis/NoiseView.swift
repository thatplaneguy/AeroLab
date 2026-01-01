//
//  NoiseView.swift
//  AeroLab
//
//  Created by Pranav on 23/12/2025.
//

import SwiftUI

struct NoiseView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Basic Data Analysis",
            totalScreens: 8,
            currentScreenIndex: 3,
            title: "Noise and Signal",
            showCard: true,
            onContinue: {
                path.append("DataSpreadView")
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                When collecting data, not all data points could represent the true behaviour. In the context of aeronautics, not all data points could represent the aircraft's true behaviour. Some variations could be real, and some could be random errors (called noise) from the sensors, the environment, or approximations in numerical calcuations. 
                
                Consider a sensor measuring the roll rate, P(t). We can call the true roll rate, Ptrue(t), but the measured roll rate, Pmeasured, would be affected by noise, as shown:
                Pmeasured(t) = Ptrue(t) + ϵ(t)
                
                Where ϵ(t) is random noise. This could be due to electrical fluctuations in the sensor, airframe vibration, etc. If ϵ(t) is ignored, analysing this data may incorrectly suggest that the aircraft is unstable or oscillating. Although random noise may have not been the primary issue, relying on one sensor or using erroneous data can lead to fatal incidents, such as those surrounding the 737 MAX aircraft.
                
                Noise can be high-frequency, such as a jitter in a gyroscope, or low-frequency, such as general drift over time. One such way of mitigating this is to average multiple measurements to reduce the impact of high-frequency noise (anomalies). Taking repeat measurements can also highlight patterns - if these 'anomalies' persist across mutliple repeats, this would more likely be signal rather than noise.
                
                Signal often resembles real behaviour, such as a change in pitch, response to a control surface, or a gust of wind. 
                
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
        NoiseView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
