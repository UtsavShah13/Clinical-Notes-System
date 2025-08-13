//
//  ContentView.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct SectionView: View {
    let title: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.subheadline).bold()
            TextEditor(text: $text)
                .frame(minHeight: 80)
                .padding(8)
                .background(RoundedRectangle(cornerRadius: 8).fill(Color(UIColor.secondarySystemBackground)))
        }
    }
}
