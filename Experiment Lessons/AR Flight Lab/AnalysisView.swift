//
//  AnalysisView.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//

import SwiftUI

struct AnalysisView: View {
    
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    let experimentData: ExperimentData
    let customization: GraphCustomizationModel
    
    var body: some View {
        
        let explanation = AnalysisTextBuilder.explanation(
            independent: experimentData.independent,
            dependent: experimentData.dependent
        )

        LessonContainer(
            path: $path,
            projectTitle: "AR Flight Lab",
            totalScreens: 7,
            currentScreenIndex: 6,
            title: "Graph Analysis",
            showCard: true,
            onContinue: {
                path.append("ExperimentEndView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            
            // MARK: Chart Card
            VStack {
                ChartView(
                    experimentData: experimentData,
                    customization: customization
                )
            }
            .frame(height: UIScreen.main.bounds.height * 0.55)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(.ultraThinMaterial)
            )
            .shadow(radius: 8)
            .padding(.horizontal, 10)
            
            // MARK: Explanation Text
            Text(explanation)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(6)
                .padding(.top, 20)
                .padding(.horizontal, 10)
        }
    }
}


struct AnalysisTextBuilder {
    
    static func explanation(
        independent: String,
        dependent: String
    ) -> String {
        
        switch (independent, dependent) {
            
        case ("Mass (g)", "Distance Travelled (m)"):
            return """
            The relationship between mass and distance forms an inverted parabola. Whilst light planes are affected more by drag and air resistance (and have a lower momentum), and so travel little distance, larger and heavier planes have more momentum, helping the plane to travel faster. Beyond an optimal mass, the plane is too heavy, so its lift is insufficient and the distance decreases, causing this negative parabola. In engineering and aeronautics, it is all about compromise. Some may thing that constantly increasing the mass would increase distance travelled, but they are forgetting that it would need more thrust to overcome this. Since in this experiment, the initial throwing power was the same, these planes tended to cover less distance. Whilst experimental noise such as differences in folding or launch force may affect the data, this parabola trend is strong enough such that the overall trend is not affected.
            """
            
        case ("Launch Angle (°)", "Distance Travelled (m)"):
            return """
            The relationship between the launch angle and the range is roughly sinusoidal. In an ideal projectile motion with no air resistance, the maximum range occurs at 45º. This is derived through the distance formula, s = v²sin(2θ)/ g, where v is velocity, θ is the angle from the horizontal, g is the graviational constant for acceleration (9.81m/s²), and s is the distance travelled. S is maximum when sin(2θ) is 1, so 2θ = arcsin(1), 2θ = 90º, θ = 45º. Similarly, we can spot that the turning point of this curve is between 40 and 50º, with subtle variations due to environmental conditions. You can differentiate the curve to find out the exact point where the gradient is 0. 
            Low angles produce short distances due to insufficient vertical lift, and extremely steep angles produce short distances because the plane gains lots of vertical distance but loses horizontal distance due to air resistance in the real world. Angles near 45º yield both the longest flight times and distances, correlating with the theoretical optimum. Real-world factors such as air resistance, lift from the wing shape, and imperfect throws all provide data that deviates from a perfect sin curve. Hence, whilst a sinusoidal model is a good approximation, it slightly overestimates the range at extreme angles and underestimates at angles near the optimum.
            """
            
            case ("Wingspan (cm)", "Flight Time (s)"):
            return """
            The relationship between wingspan and flight time is not strictly linear, but shows diminishing returns which results in a parabolic trend. Initially, whilst increasing the wingspan produces lift and increases stability, allowing the aircraft to glide longer, beyond a certain point the added surface area increases drag and weight, such that the benefits of lift are now outweight, leading to smaller rate of change of increase. This relationship between forces leads to a parabolic curve rather than a linear proportion. Furthermore, differences in environmental factors could further increase experimental noise, exaggerating this pattern. In the context of a paper plane experiment, this could represent differences in folding the plane, or a different launch strength / height, or other affecting factors. We can model the line as an equation to therefore find the best performing aircraft. Uncertainties are shown through error bars and highlight the 'probable' mistake that could have been made during measurement. For example, as the error bars here are vertical they show an uncertainty in flight time - which makes sense. If we were measuring flight time with a stopwatch, it would be extremely hard to stop it right on time, and there is a high chance of measuring it wrong. To put it into context, the stopwatch may have not been triggered the instant the plane was launched and stopped the instant the plane landed, hence a large uncertainty.
            """
            
        default:
            return """
            This graph explores the relationship between the selected independent and dependent variables.
            Observing the overall trend helps identify key physical principles governing the system.
            """
        }
    }
}

#Preview("AnalysisView – Wingspan vs Flight Time") {
    
    // Generate sample data using your generator
    let mockExperiment = SampleDataGenerator.generate(scenario: .wingspanVsFlightTime)

    let mockCustomization = GraphCustomizationModel()
    
    NavigationStack {
        AnalysisView(
            path: .constant(NavigationPath()),
            experimentData: mockExperiment,
            customization: mockCustomization
        )
    }
}
