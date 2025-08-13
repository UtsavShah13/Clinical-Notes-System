//
//  ContentView.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var appVM = AppViewModel()
    @StateObject private var adminVM = AdminViewModel(doctors: MockData.shared)

    var body: some View {
        NavigationView {
            VStack(spacing: 12) {
                Picker("Role", selection: $appVM.role) {
                    ForEach(UserRole.allCases) { role in
                        Text(role.rawValue).tag(role)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding([.horizontal, .top])

                Group {
                    if appVM.role == .doctor {

                        if let firstDoctor = adminVM.doctors.first {
                            DoctorHomeView(viewModel: DoctorViewModel(doctor: firstDoctor))
                        } else {
                            Text("No doctor data")
                        }
                    } else {
                        AdminHomeView(viewModel: adminVM)
                    }
                }
                .animation(.easeInOut, value: appVM.role)
                .transition(.opacity)

                Spacer()
            }
            .navigationTitle("Orris Clinicals")
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    ContentView()
}
