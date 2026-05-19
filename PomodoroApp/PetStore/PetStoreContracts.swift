//
//  PetStoreContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.01.2026.
//

import Foundation

protocol PetStoreViewModelProtocol {
    var delegate: PetStoreViewModelDelegate? { get set }
    func cellForItemAt(index: IndexPath) -> PetModel
    func didSelectItemAt(_ indexPath: IndexPath) -> PetModel
}

enum PetStoreViewModelOutput {
    
}

protocol PetStoreViewModelDelegate {
    func handleViewModelOutputs(_ output: PetStoreViewModelOutput)
}
