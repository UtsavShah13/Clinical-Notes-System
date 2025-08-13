//
//  DoctorHomeView.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

//struct DoctorHomeView: View {
//    @ObservedObject var viewModel: DoctorViewModel
//    @State private var selectedPatient: Patient?
//    @State private var showLabSheet: Bool = false
//
//    var body: some View {
//        List {
//            Section(header: header) {
//                ForEach(viewModel.doctor.patients) { patient in
//                    PatientCard(patient: patient) {
//                        selectedPatient = patient
//                    }
//                }
//            }
//        }
//        .listStyle(InsetGroupedListStyle())
//        .sheet(item: $selectedPatient) { patient in
//            PatientDetailView(patient: patient, onSave: { updated in
//                viewModel.updatePatient(updated)
//            }, showLabSheet: $showLabSheet)
//            .presentationDetents([.fraction(0.95)])
//        }
//        .sheet(isPresented: $showLabSheet) {
//            if let patient = selectedPatient {
//                LabResultsSheet(results: patient.labResults)
//            } else {
//                Text("No patient selected")
//            }
//        }
//    }
//
//    var header: some View {
//        HStack {
//            VStack(alignment: .leading) {
//                Text(viewModel.doctor.name).font(.title2).bold()
//                Text(viewModel.doctor.specialization).font(.subheadline).foregroundColor(.secondary)
//            }
//            Spacer()
//            VStack {
//                Text("Notes")
//                Text("\(viewModel.doctor.notesCount)")
//                    .font(.title3).bold()
//            }
//        }
//        .padding(.vertical, 6)
//    }
//}

struct DoctorHomeView: View {
    @ObservedObject var viewModel: DoctorViewModel
    @State private var showPatientDetail: Bool = false
    @State private var showLabSheet: Bool = false

    var body: some View {
        VStack {
            List {
                Section(header: header) {
                    ForEach(viewModel.doctor.patients) { patient in
                        PatientCard(patient: patient) {
                            viewModel.selectedPatient = patient
                            showPatientDetail = true
                        }
                    }
                }
            }
            .listStyle(InsetGroupedListStyle())
        }
        .fullScreenCover(isPresented: $showPatientDetail) {
            if let patient = viewModel.selectedPatient {
                PatientDetailView(
                    patient: patient,
                    onSave: { updated in
                        viewModel.updatePatient(updated)
                    },
                    showLabSheet: $showLabSheet
                )
            }
        }
        .sheet(isPresented: $showLabSheet) {
            if let patient = viewModel.selectedPatient {
                LabResultsSheet(results: patient.labResults)
            }
        }
    }

    func hideDetilView() {
        showPatientDetail = false
    }
    var header: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(viewModel.doctor.name).font(.title2).bold()
                Text(viewModel.doctor.specialization).font(.subheadline).foregroundColor(.secondary)
            }
            Spacer()
            VStack {
                Text("Notes")
                Text("\(viewModel.doctor.notesCount)")
                    .font(.title3).bold()
            }
        }
        .padding(.vertical, 6)
    }
}
