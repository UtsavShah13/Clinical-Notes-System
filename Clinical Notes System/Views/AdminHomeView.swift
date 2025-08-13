//
//  AdminHomeView.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct AdminHomeView: View {
    @ObservedObject var viewModel: AdminViewModel
    @State private var selectedDoctor: DoctorModel?

    var body: some View {
        List {
            ForEach(viewModel.doctors) { doctor in
                NavigationLink(destination: AdminDoctorDetailView(doctor: doctor)) {
                    DoctorCard(doctor: doctor)
                }
            }
        }
        .listStyle(InsetGroupedListStyle())
        .navigationTitle("Admin")
    }
}
