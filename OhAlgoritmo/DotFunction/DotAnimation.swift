//
//  DotAnimation.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 01/07/26.
//


import SwiftUI

struct DotAnimation: View {
    
    let ONColor: Color
    let OFFColor: Color
    let SelectedColor: Color
    let selfCoord: coordXY
    
    @Binding var selectXY: coordXY?
    @Binding var checkingXY: Set<coordXY>
    @Binding var isOn: Bool
    @Binding var isSelected: Bool
    
    
    var body: some View {
        
        VStack {
            
            if selectXY == selfCoord {
                Button{
                    dotSelect()
                }label: {
                    Circle()
                        .fill(SelectedColor)
                }
            }
            else if checkingXY.contains(selfCoord) {
                
                GeometryReader{ geo in
                    Button{
                        dotAnimate()
                    }label: {
                        RoundedRectangle(
                            cornerRadius: isOn ? geo.size.height * 0.1 :  geo.size.width / 1
                        )
                        .fill(isOn ? ONColor:OFFColor)
                        .frame(
                            width: isOn ? geo.size.width * 0.7 : geo.size.width,
                            height: isOn ? geo.size.height * 0.7 : geo.size.height
                        )
                        .frame(width: geo.size.width, height: geo.size.height)
                        .rotationEffect(isOn ? .degrees(45):.degrees(0))
                    }
                }
                .transition(
                    .scale(scale: 0.15)
                    .combined(with: .opacity)
                )
            }
            else {
                Button{
                    dotSelect()
                }label: {
                    Circle()
                        .fill(OFFColor)
                }
            }
        }
    }
    
    func dotAnimate(){
        withAnimation{
            isOn.toggle()
            if checkingXY.contains(selfCoord){
                checkingXY.remove(selfCoord)
            } else {
                checkingXY.insert(selfCoord)
            }
        }
    }
    func dotSelect(){
        withAnimation{
            isSelected.toggle()
            if selectXY == selfCoord {
                selectXY = nil
            } else {
                selectXY = selfCoord
            }
        }
    }
}

#Preview {
    
    DotAnimation(
        ONColor: .yellow,
        OFFColor: .blue,
        SelectedColor: .red,
        selfCoord: coordXY(coordX: 0, coordY: 0),
        selectXY: .constant(nil),
        checkingXY: .constant([]),
        isOn: .constant(false),
        isSelected: .constant(false)
    )
    .scaledToFit()
}
