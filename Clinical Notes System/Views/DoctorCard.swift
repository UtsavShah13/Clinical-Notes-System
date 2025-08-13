//
//  DoctorCard.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct DoctorCard: View {
    let doctor: DoctorModel
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(doctor.name).font(.headline)
                Text(doctor.specialization).font(.subheadline).foregroundColor(.secondary)
            }
            Spacer()
            VStack(alignment: .trailing) {
                Text("Patients")
                    .font(.caption).foregroundColor(.secondary)
                Text("\(doctor.patients.count)")
                    .font(.title3).bold()
            }
        }
        .padding(.vertical, 8)
    }
}
