//
//  ContentView.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct PatientCard: View {
    let patient: Patient
    var onTap: (() -> Void)?

    var body: some View {
        Button(action: { onTap?() }) {
            HStack(alignment: .top, spacing: 12) {
                Circle()
                    .fill(Color.accentColor.opacity(0.2))
                    .frame(width: 52, height: 52)
                    .overlay(Text(initials(from: patient.name)).font(.headline))

                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(patient.name).font(.headline)
                        Spacer()
                        Text("Age \(patient.age)")
                            .font(.subheadline).foregroundColor(.secondary)
                    }

                    HStack(spacing: 6) {
                        Text(patient.gender).font(.subheadline).foregroundColor(.secondary)
                        Divider().frame(height: 14)
                        ForEach(patient.tags, id: \ .self) { tag in
                            VitalsTag(text: tag)
                        }
                        Spacer()
                    }

                    if let lastNote = patient.notes.last {
                        Text(lastNote.diagnosis)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                }
            }
            .padding(.vertical, 8)
            .contentShape(Rectangle())
        }
        .buttonStyle(PlainButtonStyle())
    }

    func initials(from name: String) -> String {
        name.split(separator: " ").compactMap { $0.first }.prefix(2).map { String($0) }.joined()
    }
}
