//
//  DetailViewSubviews.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 07/11/25.
//

import Foundation
import SwiftUI

extension DetailView {
    var flavorAndImageView: some View {
        return VStack {
            Text(pokemon?.name?.capitalized ?? "").font(.largeTitle).foregroundColor(Color.black).multilineTextAlignment(.center).bold()
            HStack {
                AsyncImage(url: viewModel.imagePath(id: pokemon?.id ?? 1)) { image in
                    image.image?.resizable()
                }
                .frame(width: 200.0, height: 200.0)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .shadow(color: .black, radius: 10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white, lineWidth: 4).shadow(color: Color.black, radius: 10)
                )
                VStack {
                    Toggle("Shiny", isOn: $viewModel.isShiny).fontDesign(.serif).font(.system(size: 13))
                    Spacer()
                }
            }
            .padding(.bottom, 20.0)
            .frame(width: 300, height: 200.0)
            
            VStack {
                Text(pokemon?.description ?? "")
                    .multilineTextAlignment(.leading)
                    .padding([.top, .leading, .bottom], 10.0)
                    .background(Color(hue: 0.624, saturation: 0.4, brightness: 0.907, opacity: 0.509))
                    .font(.custom("PokemonGb", size: 15))
            }
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .overlay(RoundedRectangle(cornerRadius: 15).strokeBorder(style: StrokeStyle(lineWidth: 2)))
            .padding(.horizontal, 12.0)

            Spacer()
        }
        .containerRelativeFrame(.horizontal) { length, axis in
            length }
        .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
    }
}


