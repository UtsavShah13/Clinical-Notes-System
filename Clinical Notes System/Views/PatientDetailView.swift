//
//  ContentView.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct PatientDetailView: View {
    @Environment(\.presentationMode) private var presentationMode
    @State var patient: Patient
    var onSave: (Patient) -> Void
    @Binding var showLabSheet: Bool
    @State private var showLabResults = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(patient.name).font(.title2).bold()
                            Text("Age \(patient.age) • \(patient.gender)").foregroundColor(.secondary)
                        }
                        Spacer()
                        Button(action: {
                            presentationMode.wrappedValue.dismiss()
                            showLabSheet = true
                        }) {
                            Label("Labs", systemImage: "chart.bar.doc.horizontal")
                        }
                    }
                    .padding(.horizontal)

                    GroupBox(label: Label("Clinical Note", systemImage: "doc.text")) {
                        VStack(alignment: .leading, spacing: 12) {
                            SectionView(title: "Chief Complaints", text: $patient.notes[0].chiefComplaints)
                            SectionView(title: "Diagnosis", text: $patient.notes[0].diagnosis)
                            SectionView(title: "Medications", text: $patient.notes[0].medications)
                            SectionView(title: "Follow-up Plan", text: $patient.notes[0].followUpPlan)
                        }
                        .padding(.vertical)
                    }
                    .padding(.horizontal)

                    Spacer()
                }
                .padding(.top)
            }
            .navigationTitle("Patient")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(patient)
                        presentationMode.wrappedValue.dismiss()

                        let generator = UINotificationFeedbackGenerator()
                        generator.notificationOccurred(.success)
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
}

//var body: some View {
//    Form {
//        // Existing sections...
//        Section(header: Text("Actions")) {
//            Button("View Lab Results") {
//                showLabResults = true
//            }
//        }
//    }
//    .sheet(isPresented: $showLabResults) {
//        LabResultsSheet(patient: patient)
//    }
//    .navigationTitle(patient.name)
//}
