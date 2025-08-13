//
//  NoteModel.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import Foundation

class MockData {
    static var shared: [DoctorModel] = {
        let labs1 = [
            LabResult(name: "Hemoglobin", value: 12.1, units: "g/dL", refRange: 13.0...17.0),
            LabResult(name: "Fasting Glucose", value: 142, units: "mg/dL", refRange: 70...99),
            LabResult(name: "Creatinine", value: 0.9, units: "mg/dL", refRange: 0.6...1.3)
        ]

        let labs2 = [
            LabResult(name: "HbA1c", value: 7.8, units: "%", refRange: 4.0...5.6),
            LabResult(name: "LDL", value: 160, units: "mg/dL", refRange: 0...100)
        ]

        let p1 = Patient(name: "Asha Patel", age: 57, gender: "F", tags: ["Diabetes", "Hypertension"], notes: [
            Note(chiefComplaints: "Fatigue & polyuria", diagnosis: "Type 2 Diabetes Mellitus", medications: "Metformin 500mg BD", followUpPlan: "Repeat HbA1c in 3 months")
        ], labResults: labs2)

        let p2 = Patient(name: "Rahul Mehta", age: 34, gender: "M", tags: ["Asthma"], notes: [
            Note(chiefComplaints: "Wheezing since morning", diagnosis: "Acute exacerbation of asthma", medications: "Salbutamol inhaler PRN", followUpPlan: "Review in 1 week")
        ], labResults: labs1)

        let p3 = Patient(name: "Sima Rao", age: 63, gender: "F", tags: ["Hypertension"], notes: [
            Note(chiefComplaints: "Headache", diagnosis: "Essential Hypertension", medications: "Amlodipine 5mg OD", followUpPlan: "BP log for 2 weeks")
        ], labResults: labs1)

        let d1 = DoctorModel(name: "Dr. Nikhil Shah", specialization: "General Physician", patients: [p1, p3])
        let d2 = DoctorModel(name: "Dr. Priya Kapoor", specialization: "Pulmonologist", patients: [p2])
        return [d1, d2]
    }()
}
