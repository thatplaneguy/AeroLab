import SwiftUI
import RealityKit
import ARKit
import SceneKit.ModelIO

struct ARChartContainer: UIViewRepresentable {
    let model: ChartComputedModel
    let customization: GraphCustomizationModel
    let onContinue: () -> Void
    
    private let graphWidth: Float  = 0.4
    private let graphHeight: Float = 0.3
    private let padding: Float = 0.01
    private let graphYOffset: Float = 0.028
    
    // Card sizing
    private let mainCardWidth: Float = 4.0
    private let sideCardWidth: Float = 3.0
    private let sideCardPadding: Float = 0.3
    private let sideCardHeight: Float = 4.5
    private let sideCardDepth: Float = 4.0
    
    func makeUIView(context: Context) -> ARView {
        let arView = ARView(frame: .zero)
        arView.automaticallyConfigureSession = true
        
        context.coordinator.onContinue = onContinue
        // =====================================================
        // CARD ANCHOR
        // =====================================================
        let anchor = AnchorEntity(world: [0, 0, -0.6])
        arView.scene.addAnchor(anchor)
        
        let chartRoot = ModelEntity()
        anchor.addChild(chartRoot)
        
        // =====================================================
        // CARD BACKGROUND
        // =====================================================
        guard let url = Bundle.main.url(forResource: "widget", withExtension: "usdz") else {
            fatalError("❌ widget.usdz not found in app bundle")
        }
        
        do {
            let entity = try ModelEntity.loadModel(contentsOf: url)
            entity.scale = [4.0, 4.5, 4.0]
            entity.position = [graphWidth / 2, graphHeight / 2 + 0.01, 0]
            chartRoot.addChild(entity)
            
            // =====================================================
            // SIDE CARDS (FIXED EDGE-TO-EDGE PADDING)
            // =====================================================
            let baseCard = try ModelEntity.loadModel(contentsOf: url)
            
            // Left card
            let leftCard = baseCard.clone(recursive: true)
            leftCard.scale = [sideCardWidth, sideCardHeight, sideCardDepth]
            leftCard.position = [((-graphWidth / 2) - ((2 - 1.5 - 0.3) / 7.7)) - 0.1 , graphHeight / 2 + 0.01, 0]
            chartRoot.addChild(leftCard)
            
            // Right card
            let rightCard = baseCard.clone(recursive: true)
            rightCard.scale = [sideCardWidth, sideCardHeight, sideCardDepth]
            rightCard.position = [(graphWidth / 2) + ((2 + 1.5 + 0.3) / 7.2), graphHeight / 2 + 0.01, 0]
            chartRoot.addChild(rightCard)
            
            // =====================
            // TEXT
            // =====================
            
            let leftText = makeLabel(
            """
            Some questions to think about whilst interpreting the graph:

            • What physical or mathematical relationship is being shown here?
            
            • Is the trend linear, non-linear, or piecewise?
            
            • What does the gradient tell us about the system?
            
            • If there is a maximum or minimum, what causes it physically?
            
            • Is the turning point expected from theory?
            
            • How does the spread of points affect confidence in the result?
            
            • What does the uncertainty suggest about measurement quality?
            
            • Are there any outliers, and can they be justified experimentally?
            
            • Does the line of regression over-simplify the data?
            
            • Over what range is the model actually valid, if any?
            
            • Which variables were controlled, and which were not?
            
            • Could hidden variables be influencing the result?
            
            • Does this graph support or contradict your initial hypothesis?
            
            • What further data would strengthen this conclusion?
            
            """
            )

            
            let rightText = makeLabel(
            """
            Interact with the graph to explore the data in detail.

            • Tap individual points to view their exact x and y values.
            
            • Compare neighbouring points to identify local trends.
            
            • Observe how well the regression line represents the data.
            
            • Pay attention to regions where the fit begins to break down.
            
            • Consider how small changes in data might affect the model.

            
            You can return to the previous page at any time to:
            
            • Adjust graph appearance and scale
            
            • Change colours and symbols


            This view is designed to encourage exploration, not just observation.
            
            Note that a full analysis of the graph will occur on the next page.
            """
            )

            
            
            leftText.position = [((-graphWidth / 2) - ((2 - 1.5 - 0.3) / 7.7)) - 0.267 , graphHeight / 2 - 0.13, 0.01]
            rightText.position = [((graphWidth / 2) + ((2 + 1.5 + 0.3) / 7.2)) - 0.175, graphHeight / 2 - 0.1, 0.01]
            
            chartRoot.addChild(leftText)
            chartRoot.addChild(rightText)
            
            let continueCard = baseCard.clone(recursive: true)
            continueCard.scale = [0.6, 1, sideCardDepth]
            continueCard.position = [(graphWidth / 2), graphHeight / 2 - 0.25, 0]
            
            continueCard.components[ContinueButtonComponent.self] = ContinueButtonComponent()

            chartRoot.addChild(continueCard)
            
            let continueText = makeLabel("Continue")
            continueText.position = [(graphWidth / 2)-0.024, graphHeight / 2 - 0.25, 0.01]
            chartRoot.addChild(continueText)
            
        } catch {
            fatalError("❌ Failed to load USDZ: \(error)")
        }
        
        // =====================================================
        // MAP FUNCTION
        // =====================================================
        let xMin = model.xDomain.lowerBound
        let xMax = model.xDomain.upperBound
        let yMin = model.yDomain.lowerBound
        let yMax = model.yDomain.upperBound
        
        func map(x: Double, y: Double, zOffset: Float = 0.025) -> SIMD3<Float> {
            let nx = Float((x - xMin) / max(xMax - xMin, 0.0001))
            let ny = Float((y - yMin) / max(yMax - yMin, 0.0001))
            return [
                padding + nx * (graphWidth - 2 * padding),
                padding + ny * (graphHeight - 2 * padding) + graphYOffset,
                zOffset
            ]
        }
        
        // =====================================================
        // LOAD POINT MODELS
        // =====================================================
        func loadPointModel(named name: String) -> ModelEntity {
            guard let url = Bundle.main.url(forResource: name, withExtension: "usdz") else {
                fatalError("❌ \(name).usdz not found in bundle")
            }
            do { return try ModelEntity.loadModel(contentsOf: url) }
            catch { fatalError("❌ Failed to load \(name).usdz: \(error)") }
        }
        
        let pointModels: [PointSymbolOption: ModelEntity] = [
            .circle: loadPointModel(named: "circle"),
            .cross: loadPointModel(named: "cross"),
            .square: loadPointModel(named: "square"),
            .triangle: loadPointModel(named: "triangle")
        ]
        
        // =====================================================
        // AXES
        // =====================================================
        chartRoot.addChild(makeAxis(length: graphWidth, horizontal: true))
        chartRoot.addChild(makeAxis(length: graphHeight, horizontal: false))
        
        // =====================================================
        // AXIS LABELS
        // =====================================================
        let labels = makeAxisLabels(
            xText: model.xLabel,
            yText: model.yLabel
        )
        labels.forEach { chartRoot.addChild($0) }
        
        let valueLabel = makeLabel("⇉ Select a point")
        valueLabel.position = [graphWidth / 2, graphYOffset - 0.03, 0.03]
        chartRoot.addChild(valueLabel)

        // =====================================================
        // POINTS
        // =====================================================
        for p in model.points {
            let point = makePoint(
                shape: customization.pointSymbol,
                color: UIColor(customization.pointColor),
                scale: 1.0,
                models: pointModels
            )
            point.position = map(x: p.x, y: p.y, zOffset: 0.025)
            point.components[PointDataComponent.self] =
                    PointDataComponent(x: p.x, y: p.y)
            chartRoot.addChild(point)
        }
        
        // =====================================================
        // ERROR BARS
        // =====================================================
        if customization.showErrorBars {
            for bar in model.errorBars {
                let start = map(x: bar.x, y: bar.lower, zOffset: 0.02)
                let end   = map(x: bar.x, y: bar.upper, zOffset: 0.02)
                
                chartRoot.addChild(
                    makeLineSegment(
                        from: start,
                        to: end,
                        color: UIColor(customization.errorBarColor),
                        thickness: 0.0018
                    )
                )
                
                let capSize: Float = 0.008
                chartRoot.addChild(makeLineSegment(
                    from: start + [-capSize/2, 0, 0],
                    to:   start + [ capSize/2, 0, 0],
                    color: UIColor(customization.errorBarColor),
                    thickness: 0.0018
                ))
                chartRoot.addChild(makeLineSegment(
                    from: end + [-capSize/2, 0, 0],
                    to:   end + [ capSize/2, 0, 0],
                    color: UIColor(customization.errorBarColor),
                    thickness: 0.0018
                ))
            }
        }
        
        // =====================================================
        // REGRESSION LINE
        // =====================================================
        if customization.showRegressionLine, model.regression.count >= 2 {
            for i in 0..<(model.regression.count - 1) {
                let a = map(x: model.regression[i].x, y: model.regression[i].y, zOffset: 0.02)
                let b = map(x: model.regression[i + 1].x, y: model.regression[i + 1].y, zOffset: 0.02)
                chartRoot.addChild(
                    makeLineSegment(
                        from: a,
                        to: b,
                        color: UIColor(customization.regressionLineColor),
                        thickness: 0.002
                    )
                )
            }
        }
        
        chartRoot.generateCollisionShapes(recursive: true)
        
        let tapGesture = UITapGestureRecognizer(target: context.coordinator,
                                                action: #selector(Coordinator.handleTap(_:)))
        arView.addGestureRecognizer(tapGesture)

        context.coordinator.valueLabel = valueLabel

        
        return arView
    }
    
    func updateUIView(_ uiView: ARView, context: Context) {}
    
    // =====================================================
    // HELPERS
    // =====================================================
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    private func makeAxis(length: Float, horizontal: Bool) -> ModelEntity {
        let size: SIMD3<Float> = horizontal ? [length, 0.002, 0.002] : [0.002, length, 0.002]
        var mat = SimpleMaterial(color: .white, roughness: 0.4, isMetallic: false)
        if #available(iOS 18.0, *) {
            mat.faceCulling = .none
        }
        
        let axis = ModelEntity(mesh: .generateBox(size: size), materials: [mat])
        axis.position = horizontal
        ? [length / 2, graphYOffset, 0.02]
        : [0, length / 2 + graphYOffset, 0.02]
        return axis
    }
    
    private func makeAxisLabels(xText: String, yText: String) -> [ModelEntity] {
        let xLabel = makeLabel(xText)
        xLabel.position = [graphWidth - 0.1, graphYOffset - 0.02, 0.02]
        
        let yLabel = makeLabel(yText, rotate: true)
        yLabel.position = [-0.01, graphHeight - 0.125 + graphYOffset, 0.02]
        
        return [xLabel, yLabel]
    }
    
    private func makeLabel(_ text: String, rotate: Bool = false) -> ModelEntity {
        let mesh = MeshResource.generateText(
            text,
            extrusionDepth: 0.003,
            font: .systemFont(ofSize: 0.6, weight: .bold),
            containerFrame: .zero,
            alignment: .center
        )
        let mat = SimpleMaterial(color: .white, roughness: 0.3, isMetallic: false)
        let label = ModelEntity(mesh: mesh, materials: [mat])
        let bounds = label.visualBounds(relativeTo: nil)
        label.position -= bounds.center
        label.scale = [0.015, 0.015, 0.015]
        if rotate {
            label.transform.rotation = simd_quatf(angle: .pi / 2, axis: [0, 0, 1])
        }
        return label
    }
    
    private func makePoint(
        shape: PointSymbolOption,
        color: UIColor,
        scale: Float,
        models: [PointSymbolOption: ModelEntity]
    ) -> ModelEntity {
        let point = models[shape]!.clone(recursive: true)
        let shapeBias: Float = shape == .cross ? 75 : 20
        point.scale = SIMD3(repeating: 0.01 * scale * shapeBias)
        point.model?.materials = [SimpleMaterial(color: color, roughness: 0.3, isMetallic: false)]
        return point
    }
    
    private func makeLineSegment(
        from a: SIMD3<Float>,
        to b: SIMD3<Float>,
        color: UIColor,
        thickness: Float
    ) -> ModelEntity {
        let len = distance(a, b)
        let mesh = MeshResource.generateBox(size: [len, thickness, thickness])
        let mat = SimpleMaterial(color: color, roughness: 0.3, isMetallic: false)
        let line = ModelEntity(mesh: mesh, materials: [mat])
        line.position = (a + b) / 2
        let dir = normalize(b - a)
        let angle = atan2(dir.y, dir.x)
        line.transform.rotation = simd_quatf(angle: angle, axis: [0, 0, 1])
        return line
    }
    

}

struct PointDataComponent: Component {
    let x: Double
    let y: Double
}
struct ContinueButtonComponent: Component {}

@MainActor
class Coordinator: NSObject {
    weak var valueLabel: ModelEntity?
    var onContinue: (() -> Void)?

    @objc func handleTap(_ sender: UITapGestureRecognizer) {
        guard let arView = sender.view as? ARView else { return }

        let location = sender.location(in: arView)
        let hits = arView.hitTest(location)

        guard let entity = hits.first?.entity else { return }

        // 1️⃣ CONTINUE BUTTON TAP
        if entity.components[ContinueButtonComponent.self] != nil {
            onContinue?()
            return
        }

        // 2️⃣ DATA POINT TAP
        if let data = entity.components[PointDataComponent.self] {

            let text =
            """
            x: \(String(format: "%.3f", data.x))
            y: \(String(format: "%.3f", data.y))
            """

            let newLabel = MeshResource.generateText(
                text,
                extrusionDepth: 0.003,
                font: .systemFont(ofSize: 0.6, weight: .bold),
                containerFrame: .zero,
                alignment: .center
            )

            valueLabel?.model?.mesh = newLabel
        }
    }
}
