//
//  AdminDoctorDetailView.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct AdminDoctorDetailView: View {
    var doctor: DoctorModel

    var body: some View {
        List {
            Section(header: Text("Patients of \(doctor.name)")) {
                ForEach(doctor.patients) { patient in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(patient.name).bold()
                            Text(patient.tags.joined(separator: ", ")).font(.caption).foregroundColor(.secondary)
                        }
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text("Notes")
                            Text("\(patient.notes.count)")
                                .font(.headline)
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
        }
        .listStyle(InsetGroupedListStyle())
        .navigationTitle(doctor.name)
    }
}

