//
//  AnimatedView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 05/11/25.
//

import SwiftUI

struct GifView: View {
    var imageName: String = "initial"
    @State private var isPresented: Bool = false
    @State private var gifImage: Image?
    
    var body: some View {
        VStack {
            
        }
        VStack {
            if let gifImage {
                gifImage
                    .resizable()
                    .scaledToFill()
            } else {
                Text("No GIF found")
            }
        }
        .task {
            if let url = Bundle.main.url(forResource: imageName, withExtension: "gif"), !isPresented {
                CGAnimateImageAtURLWithBlock(url as CFURL, nil) { index, cgImage, stop in
                    self.gifImage = Image(uiImage: .init(cgImage: cgImage))
                    isPresented = true
                }

            }
        }
    }
}

struct StrokeText: View {
    let text: String
    let width: CGFloat
    let color: Color

    var body: some View {
        ZStack{
            ZStack{
                Text(text).offset(x:  width, y:  width)
                Text(text).offset(x: -width, y: -width)
                Text(text).offset(x: -width, y:  width)
                Text(text).offset(x:  width, y: -width)
            }
            .foregroundColor(color)
            Text(text)
        }
    }
}
