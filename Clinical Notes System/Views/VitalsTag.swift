//
//  ContentView.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct VitalsTag: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.caption)
            .bold()
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(Color(UIColor.secondarySystemBackground))
            )
            .overlay(
                Capsule().stroke(Color.primary.opacity(0.06), lineWidth: 0.5)
            )
    }
}
