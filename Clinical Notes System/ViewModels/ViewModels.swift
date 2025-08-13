//
//  NoteModel.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import Foundation

enum UserRole: String, CaseIterable, Identifiable {
    case doctor = "Doctor"
    case admin = "Admin"
    var id: String { rawValue }
}

// MARK: - AppViewModel

class AppViewModel: ObservableObject {
    @Published var role: UserRole = .doctor
}

// MARK: - DoctorViewModel
class DoctorViewModel: ObservableObject {
    @Published var doctor: DoctorModel
    @Published var selectedPatient: Patient?

    init(doctor: DoctorModel) {
        self.doctor = doctor
    }

    func updatePatient(_ patient: Patient) {
        if let idx = doctor.patients.firstIndex(where: { $0.id == patient.id }) {
            doctor.patients[idx] = patient
            objectWillChange.send()
        }
    }
}


// MARK: - AdminViewModel
class AdminViewModel: ObservableObject {
    @Published var doctors: [DoctorModel]
    init(doctors: [DoctorModel]) {
        self.doctors = doctors
    }
}
