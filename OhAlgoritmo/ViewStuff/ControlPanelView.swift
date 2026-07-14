//
//  ControlPanelView.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 13/07/26.
//

import SwiftUI

struct ControlPanelView: View {
    
    @Binding var isRunning: Bool
    @Binding var elapsedTime: TimeInterval
    @State private var poweredOn = [
        true, true,
        true, true
    ]
    
    let colors: [Color] = [
        .orangeSet,
        .redSet,
        .pinkSet,
        .blueSet
    ]
    
    var body: some View {
        
        HStack {
            Rectangle()
                .fill(.black)
                .frame(height: 200)
                .overlay(
                    HStack {
                        
                        VStack(spacing: 12) {
                          
                            ForEach(0..<4, id: \.self) { item in
                                
                                Button {
                                    print("Botón \(item + 1)")
                                    
                                } label: {
                                    HStack {
                                        
                                        SquareMiniView(
                                            number: item + 1,
                                            color: colors[item]
                                        )
                                       
                                    }
                                }
                                
                            }
                        }
                        .padding(10)
                        Spacer()
                        VStack {
                            SevenSegmentClock(isRunning: $isRunning, elapsedTime: $elapsedTime)
                                .frame(width: 120, height: 60)
                                .padding(.vertical, 22)
                            
                           
                            
                            HStack{
                                Image(systemName: "play.fill")
                                    .foregroundStyle(Color.white)
                                
                                Image(systemName: "eye.trianglebadge.exclamationmark.fill")
                                    .foregroundStyle(Color.redSet)
                                Text("DANGER")
                                    .foregroundStyle(Color.redSet)
                            }
                            Spacer()
                        }
                        Spacer()
                        
                        VStack {
                            ZStack{
                                Image("DimentionCounter")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 140, height: 140)
                                    .padding(.horizontal, -10)
                                
                                Grid{
                                    ForEach(0..<1){ item in
                                        PowerGrid(poweredOn: $poweredOn)
                                                .frame(width: 160, height: 160)
                                    }
                                }
                            }
                            Spacer()
                        }
                    }
                )
        }
    }
}

struct PowerGrid: View {
    
    @Binding var poweredOn: [Bool]
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            HStack(spacing: 0) {
                cell(index: 0)
                cell(index: 1)
            }
            
            HStack(spacing: 0) {
                cell(index: 2)
                cell(index: 3)
            }
        }
    }
    @ViewBuilder
    private func cell(index: Int) -> some View {

        Button {
            poweredOn[index].toggle()

        } label: {

            Rectangle()
                .fill(.black)
                .opacity(poweredOn[index] ? 0.01 : 0.95)
        }
        .buttonStyle(.plain)
    }
}

struct SquareMiniView: View {
    
    let number: Int
    let color: Color
    
    var body: some View {
        
        ZStack {
            
            RoundedRectangle(cornerRadius: 2)
                .fill(color)
                .frame(width: 30, height: 30)
                .offset(x: 5, y: 5)
            
            RoundedRectangle(cornerRadius: 2)
                .fill(.white)
                .frame(width: 30, height: 30)
                .overlay {
                    Text("\(number)")
                        .foregroundStyle(.black)
                        .offset(x: -2, y: -2)
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 2)
                        .stroke(.black, lineWidth: 3)
                }
        }
    }
}


#Preview {
    ControlPanelView(isRunning: .constant(false), elapsedTime: .constant(0))
}
