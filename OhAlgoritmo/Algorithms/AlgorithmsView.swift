//
//  SettingsView.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 06/07/26.
//

import SwiftUI

enum SearchAlgorithm: Equatable {
    case linear
    case binary
}

struct Algorithm: Identifiable {
    let id = UUID()
    let name: String
    let shortDescription: String
    let complexity: String
    let wikipediaURL: URL
    let titleColor: Color
    let searchAlgorithm: SearchAlgorithm?
}

struct AlgorithmsView: View {
    
    @Binding var selectedAlgorithm: SearchAlgorithm
    
    let algorithms: [Algorithm] = [
        Algorithm(
            name: "Linear Search",
            shortDescription: "Checks each element one by one until it finds the target.",
            complexity: "O(n)",
            wikipediaURL: URL(string: "https://en.wikipedia.org/wiki/Linear_search")!,
            titleColor: .orangeSet,
            searchAlgorithm: .linear
        ),
        
        Algorithm(
            name: "Binary Search",
            shortDescription: "Repeatedly divides a sorted array in half.",
            complexity: "O(log n)",
            wikipediaURL: URL(string: "https://en.wikipedia.org/wiki/Binary_search_algorithm")!,
            titleColor: .blueSet,
            searchAlgorithm: .binary
        ),
        
        Algorithm(
            name: "Bubble Sort",
            shortDescription: "Repeatedly swaps adjacent elements until sorted.",
            complexity: "O(n²)",
            wikipediaURL: URL(string: "https://en.wikipedia.org/wiki/Bubble_sort")!,
            titleColor: .pinkSet,
            searchAlgorithm: nil
        ),
        
        Algorithm(
            name: "Selection Sort",
            shortDescription: "Finds the smallest value and places it first.",
            complexity: "O(n²)",
            wikipediaURL: URL(string: "https://en.wikipedia.org/wiki/Selection_sort")!,
            titleColor: .redSet,
            searchAlgorithm: nil
        ),
        
        Algorithm(
            name: "Insertion Sort",
            shortDescription: "Builds a sorted section one element at a time.",
            complexity: "O(n²)",
            wikipediaURL: URL(string: "https://en.wikipedia.org/wiki/Insertion_sort")!,
            titleColor: .green,
            searchAlgorithm: nil
        ),
        
        Algorithm(
            name: "Merge Sort",
            shortDescription: "Divides the array and merges sorted halves.",
            complexity: "O(n log n)",
            wikipediaURL: URL(string: "https://en.wikipedia.org/wiki/Merge_sort")!,
            titleColor: .purple,
            searchAlgorithm: nil
        )
    ]
    
    var body: some View {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(algorithms) { algorithm in
                        AlgorithmsCardView(
                            algorithm: algorithm,
                            isSelected: algorithm.searchAlgorithm
                                == selectedAlgorithm
                        ) {
                            guard let searchAlgorithm =
                                    algorithm.searchAlgorithm else {
                                return
                            }
                            
                            selectedAlgorithm = searchAlgorithm
                        }
                    }
                }
                .padding()
            }
            
    }
}

struct AlgorithmsCardView: View {
    
    let algorithm: Algorithm
    let isSelected: Bool
    let onSelect: () -> Void
    
    private var isSelectable: Bool {
        algorithm.searchAlgorithm != nil
    }
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Button(action: onSelect) {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.black)
                    .frame(height: 110)
                    .overlay(alignment: .topLeading) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(algorithm.name)
                                .font(.headline)
                                .foregroundStyle(isSelected ? algorithm.titleColor : Color.white)
                            
                            Text(algorithm.shortDescription)
                                .font(.subheadline)
                                .foregroundStyle(.white)
                        }
                        .padding()
                        .padding(.trailing, 36)
                    }
                    .overlay(alignment: .bottomTrailing) {
                        Text(algorithm.complexity)
                            .font(.headline)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                    }
            }
            .buttonStyle(.plain)
            .disabled(!isSelectable)
            
            Link(destination: algorithm.wikipediaURL) {
                Image(systemName: "info.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.blue)
            }
            .buttonStyle(.plain)
            .padding(12)
        }
        .opacity(isSelected ? 1 : 0.5)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

#Preview {
    AlgorithmsPreview()
}

private struct AlgorithmsPreview: View {
    
    @State private var selectedAlgorithm: SearchAlgorithm = .linear
    
    var body: some View {
        AlgorithmsView(selectedAlgorithm: $selectedAlgorithm)
    }
}
