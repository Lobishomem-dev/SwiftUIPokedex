//
//  ChartView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 20/11/25.
//

import SwiftUI
import CoreGraphics
import Foundation

// MARK: - Data Model

struct RadarChartDataPoint {
    let category: String
    var value: Double // Value between 0.0 and 1.0 (normalized for drawing)
}

// MARK: - RadarChartShape (Data Polygon)

struct RadarChartShape: Shape {
    var dataPoints: [RadarChartDataPoint]
    let maxValue: Double
    let numberOfAxes: Int
    
    // AnimatableData is useful for smooth transitions when values change (optional but good practice)
    var animatableData: AnimatableVector {
        get { AnimatableVector(magnitudeSquared: 1, values: dataPoints.map(\.value)) }
        set {
            for i in 0..<dataPoints.count {
                dataPoints[i].value = newValue.values[i]
            }
        }
    }

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2.0
        
        guard numberOfAxes > 0 else { return path }
        
        for i in 0..<numberOfAxes {
            let angle = (2.0 * .pi / Double(numberOfAxes)) * Double(i)
            let value = dataPoints.indices.contains(i) ? dataPoints[i].value : 0.0
            // Normalize value relative to max value and radius
            let pointRadius = radius * CGFloat(value / maxValue)
            
            let point = CGPoint(
                x: center.x + pointRadius * cos(CGFloat(angle)),
                y: center.y + pointRadius * sin(CGFloat(angle))
            )
            
            if i == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }
        path.closeSubpath()
        return path
    }
}

// MARK: - RadarChartGrid (Background Web)

struct RadarChartGrid: View {
    let numberOfAxes: Int
    let numberOfLevels: Int = 4 // Number of concentric rings
    let labels: [String]
    
    var body: some View {
        GeometryReader { geometry in
            let center = CGPoint(x: geometry.size.width / 2, y: geometry.size.height / 2)
            let radius = min(geometry.size.width, geometry.size.height) / 2.0
            
            ZStack {
                // Draw the concentric rings
                ForEach(1...numberOfLevels, id: \.self) { level in
                    Path { path in
                        let levelRadius = radius * CGFloat(level) / CGFloat(numberOfLevels)
                        for i in 0...numberOfAxes {
                            let angle = (2.0 * .pi / Double(numberOfAxes)) * Double(i)
                            let point = CGPoint(
                                x: center.x + levelRadius * cos(CGFloat(angle)),
                                y: center.y + levelRadius * sin(CGFloat(angle))
                            )
                            if i == 0 {
                                path.move(to: point)
                            } else {
                                path.addLine(to: point)
                            }
                        }
                    }
                    .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                }
                
                // Draw the axes lines
                Path { path in
                    for i in 0..<numberOfAxes {
                        let angle = (2.0 * .pi / Double(numberOfAxes)) * Double(i)
                        let endPoint = CGPoint(
                            x: center.x + radius * cos(CGFloat(angle)),
                            y: center.y + radius * sin(CGFloat(angle))
                        )
                        path.move(to: center)
                        path.addLine(to: endPoint)
                    }
                }
                .stroke(Color.gray.opacity(0.7), lineWidth: 1)
                
                // Add labels around the perimeter
                ForEach(0..<numberOfAxes, id: \.self) { i in
                    let angle = (2.0 * .pi / Double(numberOfAxes)) * Double(i)
                    let labelOffset = radius + 20 // Distance from center
                    let point = CGPoint(
                        x: center.x + labelOffset * cos(CGFloat(angle)),
                        y: center.y + labelOffset * sin(CGFloat(angle))
                    )
                    Text(labels.indices.contains(i) ? labels[i] : "")
                        .position(point)
                        .font(.caption)
                }
            }
        }
    }
}

// MARK: - ContentView (Example Usage)

struct ChartView: View {
    // Example data for 6 axes (normalized to a max of 1.0)
    let chartData: [RadarChartDataPoint]
    
    var body: some View {
        VStack {
            Text("Estadisticas")
                .font(.title2)
                .padding(.bottom)
            
            ZStack {
                RadarChartGrid(
                    numberOfAxes: chartData.count,
                    labels: chartData.map(\.category)
                )
                .padding(40) // Give space for labels
                
                RadarChartShape(
                    dataPoints: chartData,
                    maxValue: 1.0,
                    numberOfAxes: chartData.count
                )
                .fill(Color.blue.opacity(0.5))
                .stroke(Color.blue, lineWidth: 2)
                .padding(40) // Match padding with the grid
            }
            .frame(width: 300, height: 300)
            .aspectRatio(1, contentMode: .fit)
        }
    }
}


// Add this helper struct if not already available in your project
struct AnimatableVector: VectorArithmetic, Animatable {
    var magnitudeSquared: Double
    
    var values: [Double] = []
    
    var animatableData: AnimatableVector {
        get { self }
        set { self = newValue }
    }
    
    mutating func scale(by rhs: Double) {
        for i in 0..<values.count {
            values[i] *= rhs
        }
    }
    
    static var zero: AnimatableVector {
        AnimatableVector(magnitudeSquared: 1, values: [])
    }
    
    static func + (lhs: AnimatableVector, rhs: AnimatableVector) -> AnimatableVector {
        let count = min(lhs.values.count, rhs.values.count)
        var newValues = [Double](repeating: 0.0, count: count)
        for i in 0..<count {
            newValues[i] = lhs.values[i] + rhs.values[i]
        }
        return AnimatableVector(magnitudeSquared: 1, values: newValues)
    }
    
    static func - (lhs: AnimatableVector, rhs: AnimatableVector) -> AnimatableVector {
        let count = min(lhs.values.count, rhs.values.count)
        var newValues = [Double](repeating: 0.0, count: count)
        for i in 0..<count {
            newValues[i] = lhs.values[i] - rhs.values[i]
        }
        return AnimatableVector(magnitudeSquared: 1, values: newValues)
    }
}
