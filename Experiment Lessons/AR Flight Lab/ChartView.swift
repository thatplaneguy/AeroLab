import SwiftUI
import Charts
import UIKit

// MARK: - Chart Datum
struct ChartDatum: Identifiable {
    let id = UUID()
    let x: Double
    let y: Double
    let color: Color
    let size: CGFloat
}

// MARK: - Error Bar Datum
struct ErrorBarDatum: Identifiable {
    let id = UUID()
    let x: Double
    let lower: Double
    let upper: Double
    let capWidth: Double
    let color: Color
}

// MARK: - Chart Computed Output (FOR AR + 2D)
struct ChartComputedModel {
    let points: [ChartDatum]
    let regression: [ChartDatum]
    let errorBars: [ErrorBarDatum]
    let xDomain: ClosedRange<Double>
    let yDomain: ClosedRange<Double>
    let xLabel: String
    let yLabel: String
}

// MARK: - Chart View
struct ChartView: View {

    let experimentData: ExperimentData
    let customization: GraphCustomizationModel

    // 🔑 SINGLE SOURCE OF TRUTH
    var computedModel: ChartComputedModel {

        let pointsData: [ChartDatum] = experimentData.points.map {
            ChartDatum(
                x: $0.x,
                y: $0.y,
                color: customization.pointColor,
                size: 80
            )
        }

        let regressionData: [ChartDatum] =
        generateRegressionPoints(for: experimentData).map {
            ChartDatum(
                x: $0.x,
                y: $0.y,
                color: customization.regressionLineColor,
                size: 2
            )
        }

        // Axis domains with padding (UNCHANGED)
        let xValues = pointsData.map(\.x)
        let yValues = pointsData.map(\.y)

        let xMinRaw = xValues.min() ?? 0
        let xMaxRaw = xValues.max() ?? 1
        let yMinRaw = yValues.min() ?? 0
        let yMaxRaw = yValues.max() ?? 1

        let xPadding = (xMaxRaw - xMinRaw) * 0.2
        let yPadding = (yMaxRaw - yMinRaw) * 0.2

        let xMin = xMinRaw - xPadding
        let xMax = xMaxRaw + xPadding
        let yMin = yMinRaw - yPadding
        let yMax = yMaxRaw + yPadding

        let capWidth = (xMaxRaw - xMinRaw) / 50

        let errorBars: [ErrorBarDatum] =
        experimentData.points.compactMap { p in
            guard let u = p.uncertainty else { return nil }
            return ErrorBarDatum(
                x: p.x,
                lower: p.y - u,
                upper: p.y + u,
                capWidth: capWidth,
                color: customization.errorBarColor.opacity(0.25)
            )
        }

        return ChartComputedModel(
            points: pointsData,
            regression: regressionData,
            errorBars: errorBars,
            xDomain: xMin...xMax,
            yDomain: yMin...yMax,
            xLabel: experimentData.independent.displayName,
            yLabel: experimentData.dependent.displayName
        )
    }

    // MARK: - VIEW BODY
    var body: some View {

        let model = computedModel

        VStack {
            Chart {

                // DATA POINTS
                ForEach(model.points) { d in
                    PointMark(
                        x: .value(model.xLabel, d.x),
                        y: .value(model.yLabel, d.y)
                    )
                    .symbol(customization.pointSymbol.shape)
                    .symbolSize(d.size)
                    .foregroundStyle(d.color)

                    PointMark(
                        x: .value(model.xLabel, d.x),
                        y: .value(model.yLabel, d.y)
                    )
                    .symbol(customization.pointSymbol.shape)
                    .symbolSize(d.size * 1.6)
                    .foregroundStyle(d.color.opacity(0.25))
                }

                // REGRESSION LINE
                if customization.showRegressionLine {
                    ForEach(model.regression) { r in
                        LineMark(
                            x: .value(model.xLabel, r.x),
                            y: .value(model.yLabel, r.y)
                        )
                        .foregroundStyle(r.color)
                        .lineStyle(
                            StrokeStyle(
                                lineWidth: 2,
                                lineCap: .round,
                                lineJoin: .round
                            )
                        )
                    }
                }

                // ERROR BARS
                if customization.showErrorBars {
                    ForEach(model.errorBars) { bar in

                        RuleMark(
                            x: .value(model.xLabel, bar.x),
                            yStart: .value("Lower", bar.lower),
                            yEnd: .value("Upper", bar.upper)
                        )
                        .foregroundStyle(bar.color)
                        .lineStyle(StrokeStyle(lineWidth: 0.8))

                        RuleMark(
                            xStart: .value(model.xLabel, bar.x - bar.capWidth),
                            xEnd: .value(model.xLabel, bar.x + bar.capWidth),
                            y: .value("Lower", bar.lower)
                        )
                        .foregroundStyle(bar.color)
                        .lineStyle(StrokeStyle(lineWidth: 0.8))

                        RuleMark(
                            xStart: .value(model.xLabel, bar.x - bar.capWidth),
                            xEnd: .value(model.xLabel, bar.x + bar.capWidth),
                            y: .value("Upper", bar.upper)
                        )
                        .foregroundStyle(bar.color)
                        .lineStyle(StrokeStyle(lineWidth: 0.8))
                    }
                }
            }
            .chartXScale(domain: model.xDomain)
            .chartYScale(domain: model.yDomain)
            .chartXAxisLabel(model.xLabel)
            .chartYAxisLabel(model.yLabel)
            .padding(.horizontal, 12)
            .padding(.vertical, 16)
            .chartXAxis {
                AxisMarks(position: .bottom) {
                    AxisValueLabel()
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.secondary)
                    AxisGridLine().foregroundStyle(.clear)
                    AxisTick().foregroundStyle(.clear)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) {
                    AxisValueLabel()
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.secondary)
                    AxisGridLine().foregroundStyle(.clear)
                    AxisTick().foregroundStyle(.clear)
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(.white.opacity(0.08))
                    )
            )
        }
    }

    // MARK: - REGRESSION ENGINE (UNCHANGED)

    private func generateRegressionPoints(for data: ExperimentData, resolution: Int = 120) -> [CGPoint] {
        let xs = data.points.map(\.x)
        let minX = xs.min() ?? 0
        let maxX = xs.max() ?? 1
        let step = (maxX - minX) / Double(resolution - 1)

        let powerParams = powerLawRegression(points: data.points)
        let quadParams = quadraticRegression(points: data.points)
        let sinParams = sinusoidalModel(points: data.points)

        return (0..<resolution).map { i in
            let x = minX + Double(i) * step
            let y: Double
            switch data.regressionType {
            case .linear:
                let (a, b) = powerParams
                y = a * pow(x, b)
            case .parabolic:
                let (A, B, C) = quadParams
                y = A * x * x + B * x + C
            case .sinusoidal:
                let (base, A) = sinParams
                let t = (x - minX) / (maxX - minX)
                y = base + A * sin(.pi * t)
            }
            return CGPoint(x: x, y: y)
        }
    }

    private func powerLawRegression(points: [DataPoint]) -> (Double, Double) {
        let filtered = points.filter { $0.x > 0 && $0.y > 0 }
        let n = Double(filtered.count)
        guard n > 1 else { return (0, 1) }
        let lx = filtered.map { log($0.x) }
        let ly = filtered.map { log($0.y) }
        let sx = lx.reduce(0, +)
        let sy = ly.reduce(0, +)
        let sxy = zip(lx, ly).map(*).reduce(0, +)
        let sx2 = lx.map { $0 * $0 }.reduce(0, +)
        let b = (n * sxy - sx * sy) / (n * sx2 - sx * sx)
        let a = exp((sy - b * sx) / n)
        return (a, b)
    }

    private func quadraticRegression(points: [DataPoint]) -> (Double, Double, Double) {
        let peak = points.max(by: { $0.y < $1.y })!
        let h = peak.x
        let k = peak.y
        var num = 0.0, den = 0.0
        for p in points {
            let dx = p.x - h
            num += (p.y - k) * dx * dx
            den += dx * dx * dx * dx
        }
        let a = den != 0 ? num / den : 0
        return (a, -2 * a * h, a * h * h + k)
    }

    private func sinusoidalModel(points: [DataPoint]) -> (Double, Double) {
        let ys = points.map(\.y)
        let yMin = ys.min()!
        let yMax = ys.max()!
        return (yMin, yMax - yMin)
    }
}
