//
//  OhTheKing.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 14/07/26.
//


// Esto es lo que debi haber escrito y es a lo que me referia en la entrevista

import Foundation

struct OhTheKing {
    
    var Board = Array(0..<63) //this is because its an 8x8 and to use a binarySearch we have to SQUEZE the matrix [8,8] 8x8-1=63 due starting at 0
    var K = 42 //this can be random within the matrix or selected by the user
    
    func findTheKing() -> Int? { //funtion for findTheKing to wha the function will give to you and a ? to make it available for nil
        
        var imin = 0 //We set the end
        var iMax = 63 //We set the Start
        
        while imin <= iMax { //loop until imin is iMax
            
            let imid = imin + (iMax-imin)/2 //set the middle
            
            if Board[imid] == K { //[if] from the array [0 to 64] inside there is a middle [imid] compare [==] it to [K]the cell of our king
                print("FOUND IT!")
                return imid //return the middle to the function
            }
            else if Board [imid] < K{ //if not then... [else] then [if] array is [< K] do this
                imin = imid + 1 //change the var in perspective of the imid + 1 to not repeat the numer we have already checked
            }
            else{ //If not then... [else]
                iMax = imid - 1 //change the var in perspective of the imid - 1 to not repeat the numer we have already checked
            }
        }
        
       print("NOT FOUND")
        return nil
        
    }
}
