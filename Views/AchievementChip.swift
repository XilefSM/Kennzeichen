//
//  AchievementChip.swift
//  Kennzeichen
//
//  Created by Felix Sulzberger on 29.07.25.
//


import SwiftUI

struct AchievementChip: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.subheadline)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.blue.opacity(0.1))
            .clipShape(Capsule())
    }
}
