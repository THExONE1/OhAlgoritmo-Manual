//
//  Scroller.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 01/07/26.
//

import SwiftUI

struct ScrollerView: View {
    @State var currentValue: Int = 2
    @Binding var selectedValue : Int
    @State var dragOffset: CGFloat = 2
    
    let range: ClosedRange<Int> = 2...32
    let step: CGFloat = 20
    
    var body: some View {
        VStack {
            Text("\(selectedValue)")
                .font(Font.system(size: 40))
                .fontWeight(Font.Weight.bold)
            
            Text("\(selectedValue) X \(selectedValue)")
                .font(Font.system(size: 10))
                .fontWeight(Font.Weight.ultraLight)
        }
        
        GeometryReader { geo in
            let center = geo.size.width / 2
            ForEach(range.lowerBound..<(range.upperBound + 1), id: \.self) { tick in
                let x = center + CGFloat(tick - currentValue) * step + dragOffset
                
                VStack {
                    Spacer()
                    RoundedRectangle(cornerRadius: 10)
                        .fill(tick == selectedValue ? Color.primary : Color.gray)
                        .frame(width: tick == selectedValue ? 3 : 1, height: tick % 4 == 0 ? 20 : 10)
                    
                    Text("\(tick)")
                        .fontWeight(.light)
                        .foregroundColor(tick % 4 == 0 ? (.primary) : .clear)
                        .offset(y: 5)
                }
                .position(x: x, y: geo.size.height / 5)
            }
        }
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 0)
            
                .onChanged { gesture in
                    withAnimation(.interactiveSpring){
                        let rawOffset = gesture.translation.width
                        let offsetSteps = rawOffset / step
                        var projected = CGFloat(currentValue) - offsetSteps
                        let lower = CGFloat(range.lowerBound)
                        let upper = CGFloat(range.upperBound)
                        
                        if projected < lower {
                            let overshoot = lower - projected
                            projected = lower - log(overshoot + 1) * 2
                        }else if projected > upper {
                            let overshoot = projected - upper
                            projected = upper + log(overshoot + 1) * 2
                        }
                        
                        dragOffset = (CGFloat(currentValue) - projected) * step
                        let rounded = Int(projected.rounded())
                        selectedValue = rounded.clamped(to: range)
                    }
                }
                .onEnded{ gesture in
                    
                    let rawOffset = gesture.translation.width
                    let offsetSteps = rawOffset / step
                    let projected = CGFloat(currentValue) - offsetSteps
                    let rounded = Int(projected.rounded())
                    let finalValue = rounded.clamped(to: range)
                    withAnimation(.spring()) {
                        currentValue = finalValue
                        selectedValue = finalValue
                        dragOffset = 0
                        
                    }
                }
        )
        
    }
}
extension Comparable {
    func clamped(to limits: ClosedRange<Self>) -> Self {
        min(max(self, limits.lowerBound), limits.upperBound)
    }
}

#Preview {
    ScrollView{
        VStack {
            ScrollerView(selectedValue: .constant(2))
                .padding(.vertical)
                
        }
    }
}
