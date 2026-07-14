//
//  ContentView.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 01/07/26.
//

import SwiftUI

struct MainView: View {
    @State var selectedValue: Int = 2
    @State var timeValue: Int = 1
    @State var numActive: Bool = false
    @State var isOn: Bool = false
    @State var selectXY: coordXY?
    @State var isSelected: Bool = false
    @State var checkingXY: Set<coordXY> = []
    @State var isRunning = false
    @State var accumulatedTime: TimeInterval = 0
    @State var elapsedTime: TimeInterval = 0
    @State var isPresented: Bool = false
    @State var selectedAlgorithm: SearchAlgorithm = .linear
    @State private var timerTask: Task<Void, Never>? = nil
    @State private var searchTask: Task<Void, Never>? = nil
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack {
                    ScrollerView(selectedValue: $selectedValue)
                        .padding(.bottom)
                    VStack(spacing: 0){
                        GridView(
                            selectedValue: $selectedValue,
                            numActive: $numActive,
                            isOn: $isOn,
                            selectXY: $selectXY,
                            isSelected: $isSelected,
                            checkingXY: $checkingXY
                        )
                        .padding(.top)
                        
                        ZStack{
                            BackgroundLines()
                                .frame(height: 66)
                            HStack {
                                Spacer()
                                
                                Button{
                                    resetAll()
                                }label: {
                                    Rectangle()
                                        .fill(Color.orangeSet)
                                        .frame(width: 120, height: 66)
                                        .overlay(
                                            Text("RESET")
                                                .foregroundStyle(Color.white)
                                                .fontWeight(.light)
                                                .font(Font.system(size: 20))
                                        )
                                }
                                
                                Spacer()
                                
                                Button{
                                    togglePlay()
                                }label: {
                                    Rectangle()
                                        .fill(Color.black)
                                        .frame(width: 120, height: 66)
                                        .overlay(
                                            Text(isRunning ? "STOP" : "PLAY")
                                                .foregroundStyle(Color.white)
                                                .fontWeight(.light)
                                                .font(Font.system(size: 20))
                                        )
                                }
                                Spacer()
                            }
                        }
                        ControlPanelView(isRunning: $isRunning, elapsedTime: $elapsedTime)
                    }
                }
                .sheet(isPresented: $isPresented) {
                    AlgorithmsView(
                        selectedAlgorithm: $selectedAlgorithm
                    )
                    .presentationDetents([.medium, .large])
                }
            }
            .toolbar {
                ToolbarItemGroup {
                    Button{
                        isPresented.toggle()
                    }label: {
                        Image(systemName: "line.3.horizontal")
                    }
                }
            }
        }
        .onChange(of: selectedValue) { _, _ in
            resetAll()
        }
        .onChange(of: selectedAlgorithm) { _, _ in
            prepareForAlgorithmChange()
        }
    }
    
    
    private func togglePlay() {
        isRunning.toggle()
        
        if isRunning {
            startTimer()
            
            if searchTask == nil {
                checkingXY = []
                isOn = false
                
                searchTask = Task {
                    await runSelectedAlgorithm()
                    searchTask = nil
                }
            }
        } else {
            timerTask?.cancel()
            timerTask = nil
        }
    }
    
    private func runSelectedAlgorithm() async {
        switch selectedAlgorithm {
        case .linear:
            await LinearSearch(
                checkingXY: $checkingXY,
                selectXY: $selectXY,
                isOn: $isOn,
                selectedValue: $selectedValue,
                isRunning: $isRunning
            ).linearSearch()
            
        case .binary:
            await BinarySearch(
                checkingXY: $checkingXY,
                selectXY: $selectXY,
                isOn: $isOn,
                selectedValue: $selectedValue,
                isRunning: $isRunning
            ).binarySearch()
        }
    }
    
    private func startTimer() {
        timerTask?.cancel()
        
        timerTask = Task {
            while isRunning && !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 100_000_000) // 0.1s
                
                guard isRunning && !Task.isCancelled else { return }
                elapsedTime += 0.1
            }
        }
    }
    
    private func prepareForAlgorithmChange() {
        isRunning = false
        
        timerTask?.cancel()
        timerTask = nil
        
        searchTask?.cancel()
        searchTask = nil
        
        checkingXY = []
        isOn = false
        elapsedTime = 0
        accumulatedTime = 0
    }
    
    private func resetAll() {
        isRunning = false
        timerTask?.cancel()
        timerTask = nil
        searchTask?.cancel()
        searchTask = nil
        isRunning = false
        timerTask?.cancel()
        timerTask = nil
        
        elapsedTime = 0
        accumulatedTime = 0
        
        selectXY = nil
        isSelected = false
        checkingXY = []
    }
}

#Preview {
    MainView()
}
