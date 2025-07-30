//
//  ConfettiView.swift
//  Kennzeichen
//
//  Created by Felix Sulzberger on 29.07.25.
//


import SwiftUI

struct ConfettiView: View {
    @State private var confettiYOffsets: [CGFloat] = Array(repeating: 0, count: 15)

    var body: some View {
        ZStack {
            ForEach(0..<confettiYOffsets.count, id: \.self) { index in
                Circle()
                    .fill(randomColor(index))
                    .frame(width: 8, height: 8)
                    .position(x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                              y: confettiYOffsets[index])
                    .animation(Animation.linear(duration: 3).repeatForever(autoreverses: false), value: confettiYOffsets[index])
                    .onAppear {
                        confettiYOffsets[index] = CGFloat.random(in: 0...UIScreen.main.bounds.height)
                    }
            }
        }
    }

    private func randomColor(_ index: Int) -> Color {
        let colors: [Color] = [.blue, .green, .yellow, .orange, .purple, .pink]
        return colors[index % colors.count]
    }
}
