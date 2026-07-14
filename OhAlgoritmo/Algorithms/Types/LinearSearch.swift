//
//  LinearSearch.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 12/07/26.
//

import SwiftUI

struct LinearSearch {
    
    var checkingXY: Binding<Set<coordXY>>
    var selectXY: Binding<coordXY?>
    var isOn: Binding<Bool>
    var selectedValue: Binding<Int>
    var isRunning: Binding<Bool>
    
    func linearSearch() async {
        
        if Task.isCancelled { return }
        
        let sideLength = selectedValue.wrappedValue
        
        for coordY in 0..<sideLength {
            for coordX in 0..<sideLength {
                
                while true {
                    
                    if Task.isCancelled { return }
                    
                    let actual = coordXY(coordX: coordX, coordY: coordY)
                    
                    checkingXY.wrappedValue.insert(actual)
                    isOn.wrappedValue = true
                    
                    while !isRunning.wrappedValue {
                        if Task.isCancelled { return }
                        try? await Task.sleep(nanoseconds: 50_000_000)
                    }
                    
                    try? await Task.sleep(nanoseconds: 300_000_000)
                    
                    if actual == selectXY.wrappedValue {
                        isRunning.wrappedValue = false
                        checkingXY.wrappedValue = [actual]
                        
                        await animateCross(
                            from: actual,
                            sideLength: sideLength
                        )
                        return
                    }
                    
                    isOn.wrappedValue = false
                    checkingXY.wrappedValue.remove(actual)
                    break
                }
            }
        }
    }

    //simpleanimat
    private func animateCross(
        from target: coordXY,
        sideLength: Int
    ) async {
        for distance in 1..<sideLength {
            if Task.isCancelled { return }
            
            let coordinates = crossCoordinates(
                at: distance,
                from: target,
                sideLength: sideLength
            )
            
            if coordinates.isEmpty { continue }
            
            let duration = animationDuration(for: distance)
            
            withAnimation(.easeOut(duration: duration)) {
                checkingXY.wrappedValue.formUnion(coordinates)
            }
            
            do {
                try await Task.sleep(
                    nanoseconds: UInt64(duration * 1_000_000_000)
                )
            } catch {
                return
            }
        }
    }
    
    
    private func crossCoordinates(
        at distance: Int,
        from target: coordXY,
        sideLength: Int
    ) -> Set<coordXY> {
        let candidates = [
            coordXY(
                coordX: target.coordX - distance,
                coordY: target.coordY
            ),
            coordXY(
                coordX: target.coordX + distance,
                coordY: target.coordY
            ),
            coordXY(
                coordX: target.coordX,
                coordY: target.coordY - distance
            ),
            coordXY(
                coordX: target.coordX,
                coordY: target.coordY + distance
            )
        ]
        
        return Set(candidates.filter { coordinate in
            (0..<sideLength).contains(coordinate.coordX)
                && (0..<sideLength).contains(coordinate.coordY)
        })
    }
    
    private func animationDuration(for distance: Int) -> Double {
        let initialDuration = 0.34
        let exponentialDecay = 0.58
        let minimumDuration = 0.02
        
        return max(
            minimumDuration,
            initialDuration
                * pow(exponentialDecay, Double(distance - 1))
        )
    }
}
