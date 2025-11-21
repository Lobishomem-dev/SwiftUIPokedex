//
//  StatsView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 21/11/25.
//

import SwiftUI

struct StatsView: View {
    var stats: [Stats]?
    var body: some View {
        VStack {
            statsListView
            statsViewChart
            Spacer()
        }
    }
    
    var statsListView: some View {
            List {
                Section("Estadisticas base") {
                    HStack {
                        Text("HP")
                        Spacer()
                        Text("\(stats?[0].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Ataque")
                        Spacer()
                        Text("\(stats?[1].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Ataque especial")
                        Spacer()
                        Text("\(stats?[2].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Defensa")
                        Spacer()
                        Text("\(stats?[3].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Defensa especial")
                        Spacer()
                        Text("\(stats?[4].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Velocidad")
                        Spacer()
                        Text("\(stats?[5].base_stat ?? 0)")
                    }
                }
                .listRowBackground(Color(hue: 0.624, saturation: 0.4, brightness: 0.907, opacity: 0.509))
            }
            .pokemonBodyText()
            .scrollContentBackground(.hidden)
    }
    
    var statsViewChart : some View {
        ChartView(chartData:[
            RadarChartDataPoint(category: "Ataque", value: stats?[1].base_stat?.getPercentajeDecimal(of: 252) ?? 0),
            RadarChartDataPoint(category: "Ataque Especial",value: stats?[2].base_stat?.getPercentajeDecimal(of: 252) ?? 0),
            RadarChartDataPoint(category: "Defensa", value: stats?[3].base_stat?.getPercentajeDecimal(of: 252) ?? 0),
            RadarChartDataPoint(category: "Defensa Especial", value: stats?[4].base_stat?.getPercentajeDecimal(of: 252) ?? 0),
            RadarChartDataPoint(category: "Velocidad", value: stats?[5].base_stat?.getPercentajeDecimal(of: 252) ?? 0),
            RadarChartDataPoint(category: "HP", value: stats?[1].base_stat?.getPercentajeDecimal(of: 252) ?? 0)
        ] )
    }
}

extension Int {
    func getPercentajeDecimal(of total: Int) -> Double {
        Double(self) / Double(total)
    }
}
