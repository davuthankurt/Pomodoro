//
//  PetStoreViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.01.2026.
//

import Foundation

final class PetStoreViewModel: PetStoreViewModelProtocol {
    var delegate: PetStoreViewModelDelegate?
    
    
    func cellForItemAt(index: IndexPath) -> PetModel {
        let petList = PetModel.allCases
        
        return petList[index.item]
    }
    
    func didSelectItemAt(_ indexPath: IndexPath) -> PetModel {
        let petList = PetModel.allCases
        
        return petList[indexPath.item]
    }
}
