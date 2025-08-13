//
//  LabResultsSheet.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct LabResultsSheet: View {
    let results: [LabResult]
    @Environment(\.presentationMode) private var presentationMode

    var body: some View {
        NavigationView {
            List {
                ForEach(results) { r in
                    LabResultRow(result: r)
                }
            }
            .listStyle(InsetGroupedListStyle())
            .navigationTitle("Lab Results")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { presentationMode.wrappedValue.dismiss() }
                }
            }
        }
    }
}

//struct LabResultsSheet: View {
//    var patient: Patient
//
//    var body: some View {
//        NavigationView {
//            List(patient.labResults) { result in
//                LabResultRow(result: result)
//            }
//            .navigationTitle("Lab Results")
//            .navigationBarItems(trailing: Button("Done") {
//                dismiss()
//            })
//        }
//    }
//    @Environment(\.dismiss) private var dismiss
//}
