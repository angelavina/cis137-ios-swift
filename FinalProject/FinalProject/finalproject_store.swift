/*
 
 Final Project
 Angel Avina
 December 11, 2026
 
 */

//This is VIEWMODEL

import SwiftUI
import Combine

class FinalProjectStore: ObservableObject {
    
    @Published var cal = FinalProject()
    
    @Published var positionData = FinalProject.PositionData(
        basicX: 0,
        basicY: 0,
        measuredX: 0,
        measuredY: 0,
        tolPass: 0,
        )
    
    var Super: Double {
        positionData.SUPER
    }
    
    var pfSTATE: Color {
        if positionData.PFstate == "black" {
            return .black
        } else if positionData.PFstate == "green"{
            return .green
        } else {
            return .red
        }
    }
    
    
    @Published var bonusData = FinalProject.BonusData(
        matlC: "Select Condition",
        featureType: "Select Type",
        
        upperT: 0,
        lowerT: 0,
        nominalS: 0,
        actualS: 0,
        )
    
    var BONUS: Double {
        bonusData.bonus
    }
    
    
    @Published var virtualData = FinalProject.VirtualData(
        matlC: "Select Condition",
        featureType: "Select Type",
        
        upperT: 0,
        lowerT: 0,
        nominalS: 0,
        geometricT: 0,
        )
    
    var Virtual: Double {
        virtualData.virtual
    }
    
    
    
} // end of object
