/*
 
 Final Project
 Angel Avina
 December 11, 2026
 
 */

// This is MODEL

import Foundation

struct FinalProject{

    struct Subject : Codable, Identifiable {
        var id: String
        var name: String
        var description: String
        var imageName: String
    }
    
    struct PositionData  {
        var basicX: Double
        var basicY: Double
        var measuredX: Double
        var measuredY: Double
        var tolPass: Double
        
        var SUPER: Double {
            2*((pow((basicX - measuredX),2) + pow((basicY - measuredY),2)).squareRoot())
        }
        
        var PFstate: String {
            if SUPER == 0 || tolPass == 0{
                return "black"
            } else if SUPER <= tolPass {
                return "green"
            } else {
                return "red"
            }
        }
        
    }
    
    struct BonusData  {
        var matlC: String
        var featureType: String
        var upperT: Double
        var lowerT: Double
        var nominalS: Double
        var actualS: Double

        var bonus: Double {
            if featureType == "Internal" && matlC == "MMC"{
                return actualS - (nominalS-lowerT)
            } else if featureType == "External" && matlC == "MMC" {
                return actualS - (nominalS+upperT)
            }else if featureType == "Internal" && matlC == "LMC" {
                return actualS - (nominalS+upperT)
            }else if featureType == "External" && matlC == "LMC" {
                return actualS - (nominalS-lowerT)
            }
            return 0.0
        }
        
    }
    
    struct VirtualData  {
        var matlC: String
        var featureType: String
        var upperT: Double
        var lowerT: Double
        var nominalS: Double
        var geometricT: Double
        
        var virtual: Double {
            if featureType == "Internal" && matlC == "MMC"{
                return (nominalS-lowerT) - geometricT
            } else if featureType == "External" && matlC == "MMC" {
                return (nominalS+upperT) + geometricT
            }else if featureType == "Internal" && matlC == "LMC" {
                return (nominalS+upperT) + geometricT
            }else if featureType == "External" && matlC == "LMC" {
                return (nominalS-lowerT) - geometricT
            }
            return 0.0
        }
        
    }
    
    
} // end of object

