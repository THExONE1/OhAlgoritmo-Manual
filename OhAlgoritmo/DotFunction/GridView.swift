//
//  GridView.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 06/07/26.
//

import SwiftUI

struct coordXY: Hashable {
    let coordX: Int
    let coordY: Int
    
    func linearIndex(sideLength: Int) -> Int {
        coordY * sideLength + coordX
    }
    
    init(linearIndex: Int, sideLength: Int) {
        precondition(sideLength > 0)
        coordX = linearIndex % sideLength
        coordY = linearIndex / sideLength
    }
    
    init(coordX: Int, coordY: Int) {
        self.coordX = coordX
        self.coordY = coordY
    }
}

struct GridView: View {
    
    @Binding var selectedValue: Int
    @Binding var numActive: Bool
    @Binding var isOn: Bool
    @Binding var selectXY: coordXY?
    @Binding var isSelected: Bool
    @Binding var checkingXY: Set<coordXY>
    
    var body: some View {
        Grid(horizontalSpacing: selectedValue > 32 ? 1 : nil) {
            if numActive {
                GridRow {
                    counterMark(0)
                        .hidden()
                    
                    ForEach(0..<selectedValue, id: \.self) { item in
                        counterMark(item + 1)
                            .accessibilityLabel("Column \(item + 1)")
                    }
                }
            }
            
            ForEach(0..<selectedValue, id: \.self) { coordY in
                GridRow {
                    if numActive {
                        counterMark(coordY + 1)
                            .accessibilityLabel("Row \(coordY + 1)")
                    }
                    
                    ForEach(0..<selectedValue, id: \.self) { coordX in
                        DotAnimation(
                            ONColor: .yellow,
                            OFFColor: .white,
                            SelectedColor: .redSet,
                            selfCoord: coordXY(coordX: coordX, coordY: coordY),
                            selectXY: $selectXY,
                            checkingXY: $checkingXY,
                            isOn: $isOn,
                            isSelected: $isSelected,
                        )
                        .scaledToFit()
                    }
                }
            }
        }
        .padding()
        .background(Color.black)
    }
    
    @ViewBuilder
    private func counterMark(_ value: Int) -> some View {
        if selectedValue <= 13 {
            Text("\(value)")
                .foregroundStyle(.white)
            
        } else {
            let isBigDot = value.isMultiple(of: 4)
            
            Circle()
                .fill(.white.opacity(isBigDot ? 1 : 0.45))
                .frame(
                    width: isBigDot ? 3 : 2,
                    height: isBigDot ? 3 : 2
                )
        }
    }
}

#Preview {
    PreviewGridView()
}

private struct PreviewGridView: View {
    @State private var selectedValue = 32
    @State private var numActive = false
    @State private var isOn = false
    @State private var selectXY: coordXY? = nil
    @State private var isSelected = false
    @State private var checkingXY: Set<coordXY> = []

    var body: some View {
        GridView(
            selectedValue: $selectedValue,
            numActive: $numActive,
            isOn: $isOn,
            selectXY: $selectXY,
            isSelected: $isSelected,
            checkingXY: $checkingXY,
        )
    }
}
