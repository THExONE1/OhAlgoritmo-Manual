//
//  BinarySearch.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 13/07/26.
//

import SwiftUI

struct BinarySearch {
    
    var checkingXY: Binding<Set<coordXY>>
    var selectXY: Binding<coordXY?>
    var isOn: Binding<Bool>
    var selectedValue: Binding<Int>
    var isRunning: Binding<Bool>
    
    func binarySearch() async {
        guard let selectedCoordinate = selectXY.wrappedValue else {
            isRunning.wrappedValue = false
            return
        }
        
        let sideLength = selectedValue.wrappedValue
        let targetIndex = selectedCoordinate.linearIndex(
            sideLength: sideLength
        )
        
        var minIndex = 0
        var maxIndex = sideLength * sideLength - 1
        
        while minIndex <= maxIndex {
            guard await waitUntilRunning() else { return }
            
            let middleIndex = minIndex + (maxIndex - minIndex) / 2
            let actual = coordXY(
                linearIndex: middleIndex,
                sideLength: sideLength
            )
            
            checkingXY.wrappedValue = [actual]
            isOn.wrappedValue = true
            
            do {
                try await Task.sleep(nanoseconds: 300_000_000)
            } catch {
                return
            }
            
            guard await waitUntilRunning() else { return }
            
            if middleIndex == targetIndex {
                isRunning.wrappedValue = false
                checkingXY.wrappedValue = [actual]
                
                await animateCross(
                    from: actual,
                    sideLength: sideLength
                )
                return
            }
            
            checkingXY.wrappedValue.remove(actual)
            isOn.wrappedValue = false
            
            if targetIndex < middleIndex {
                maxIndex = middleIndex - 1
            } else {
                minIndex = middleIndex + 1
            }
        }
        
        checkingXY.wrappedValue = []
        isOn.wrappedValue = false
        isRunning.wrappedValue = false
    }
    
    private func waitUntilRunning() async -> Bool {
        while !isRunning.wrappedValue {
            if Task.isCancelled { return false }
            
            do {
                try await Task.sleep(nanoseconds: 50_000_000)
            } catch {
                return false
            }
        }
        
        return !Task.isCancelled
    }
    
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
