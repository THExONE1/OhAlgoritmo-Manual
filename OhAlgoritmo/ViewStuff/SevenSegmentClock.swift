//
//  SevenSegmentClock.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 13/07/26.
//
//  Este si me lo hizo claude

import SwiftUI

struct SevenSegmentClock: View {

    @Binding var isRunning: Bool
    @Binding var elapsedTime: TimeInterval

    private let maximumTime: TimeInterval = 600

    private let digitColor = Color.white
    private let offColor = Color.white.opacity(0.06)

    var body: some View {
        GeometryReader { geometry in

            TimelineView(.periodic(from: .now, by: 0.1)) { context in
                let currentTime = displayedTime

                let minutes = Int(currentTime) / 60
                let seconds = Int(currentTime) % 60
                let tenths = Int(currentTime * 10) % 10

                let colonIsOn =
                    !isRunning ||
                    Int(currentTime * 2).isMultiple(of: 2)

                HStack(spacing: 7) {
                    SevenSegmentDigit(
                        number: minutes,
                        digitColor: digitColor,
                        offColor: offColor
                    )

                    BlinkingColon(
                        isOn: colonIsOn,
                        onColor: digitColor,
                        offColor: offColor
                    )
                    .frame(width: geometry.size.width * 0.04)

                    SevenSegmentDigit(
                        number: seconds / 10,
                        digitColor: digitColor,
                        offColor: offColor
                    )

                    SevenSegmentDigit(
                        number: seconds % 10,
                        digitColor: digitColor,
                        offColor: offColor
                    )

                    BlinkingColon(
                        isOn: colonIsOn,
                        onColor: digitColor,
                        offColor: offColor
                    )
                    .frame(width: geometry.size.width * 0.04)

                    SevenSegmentDigit(
                        number: tenths,
                        digitColor: digitColor,
                        offColor: offColor
                    )
                }
            }
        }
        .accessibilityLabel("Cronómetro digital")
    }

    private var displayedTime: TimeInterval {
        max(0, elapsedTime)
            .truncatingRemainder(dividingBy: maximumTime)
    }
}

private struct SevenSegmentDigit: View {

    let number: Int
    let digitColor: Color
    let offColor: Color

    private static let segmentMap: [[Bool]] = [
        [true,  true,  true,  true,  true,  true,  false], // 0
        [false, true,  true,  false, false, false, false], // 1
        [true,  true,  false, true,  true,  false, true],  // 2
        [true,  true,  true,  true,  false, false, true],  // 3
        [false, true,  true,  false, false, true,  true],  // 4
        [true,  false, true,  true,  false, true,  true],  // 5
        [true,  false, true,  true,  true,  true,  true],  // 6
        [true,  true,  true,  false, false, false, false], // 7
        [true,  true,  true,  true,  true,  true,  true],  // 8
        [true,  true,  true,  true,  false, true,  true]   // 9
    ]

    private var segments: [Bool] {
        guard Self.segmentMap.indices.contains(number) else {
            return Self.segmentMap[0]
        }

        return Self.segmentMap[number]
    }

    var body: some View {
        GeometryReader { geometry in
            let availableWidth = geometry.size.width
            let availableHeight = geometry.size.height

            let thickness = availableWidth * 0.14

            let horizontalWidth =
                availableWidth - thickness * 1.6

            let verticalHeight =
                availableHeight / 2 - thickness * 1.15

            ZStack {
                horizontalSegment(
                    index: 0,
                    width: horizontalWidth,
                    thickness: thickness
                )
                .position(
                    x: availableWidth / 2,
                    y: thickness / 2
                )

                verticalSegment(
                    index: 1,
                    height: verticalHeight,
                    thickness: thickness
                )
                .position(
                    x: availableWidth - thickness / 2,
                    y: availableHeight * 0.25
                )

                verticalSegment(
                    index: 2,
                    height: verticalHeight,
                    thickness: thickness
                )
                .position(
                    x: availableWidth - thickness / 2,
                    y: availableHeight * 0.75
                )

                horizontalSegment(
                    index: 3,
                    width: horizontalWidth,
                    thickness: thickness
                )
                .position(
                    x: availableWidth / 2,
                    y: availableHeight - thickness / 2
                )

                verticalSegment(
                    index: 4,
                    height: verticalHeight,
                    thickness: thickness
                )
                .position(
                    x: thickness / 2,
                    y: availableHeight * 0.75
                )

                verticalSegment(
                    index: 5,
                    height: verticalHeight,
                    thickness: thickness
                )
                .position(
                    x: thickness / 2,
                    y: availableHeight * 0.25
                )

                horizontalSegment(
                    index: 6,
                    width: horizontalWidth,
                    thickness: thickness
                )
                .position(
                    x: availableWidth / 2,
                    y: availableHeight / 2
                )
            }
        }
    }

    private func horizontalSegment(
        index: Int,
        width: CGFloat,
        thickness: CGFloat
    ) -> some View {
        SegmentShape(orientation: .horizontal)
            .fill(
                segments[index]
                    ? digitColor
                    : offColor
            )
            .frame(
                width: width,
                height: thickness
            )
    }

    private func verticalSegment(
        index: Int,
        height: CGFloat,
        thickness: CGFloat
    ) -> some View {
        SegmentShape(orientation: .vertical)
            .fill(
                segments[index]
                    ? digitColor
                    : offColor
            )
            .frame(
                width: thickness,
                height: height
            )
    }
}

private struct BlinkingColon: View {

    let isOn: Bool
    let onColor: Color
    let offColor: Color

    var body: some View {
        GeometryReader { geometry in
            let dotSize = geometry.size.width * 0.8

            VStack(spacing: geometry.size.height * 0.25) {
                Circle()
                    .fill(isOn ? onColor : offColor)
                    .frame(
                        width: dotSize,
                        height: dotSize
                    )

                Circle()
                    .fill(isOn ? onColor : offColor)
                    .frame(
                        width: dotSize,
                        height: dotSize
                    )
            }
            .frame(
                width: geometry.size.width,
                height: geometry.size.height
            )
        }
        .animation(
            .linear(duration: 0.08),
            value: isOn
        )
    }
}


private struct SegmentShape: Shape {

    enum Orientation {
        case horizontal
        case vertical
    }

    let orientation: Orientation

    func path(in rect: CGRect) -> Path {
        var path = Path()

        switch orientation {
        case .horizontal:
            let cut = rect.height / 2

            path.move(
                to: CGPoint(
                    x: rect.minX + cut,
                    y: rect.minY
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.maxX - cut,
                    y: rect.minY
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.maxX,
                    y: rect.midY
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.maxX - cut,
                    y: rect.maxY
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.minX + cut,
                    y: rect.maxY
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.minX,
                    y: rect.midY
                )
            )

        case .vertical:
            let cut = rect.width / 2

            path.move(
                to: CGPoint(
                    x: rect.midX,
                    y: rect.minY
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.maxX,
                    y: rect.minY + cut
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.maxX,
                    y: rect.maxY - cut
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.midX,
                    y: rect.maxY
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.minX,
                    y: rect.maxY - cut
                )
            )

            path.addLine(
                to: CGPoint(
                    x: rect.minX,
                    y: rect.minY + cut
                )
            )
        }

        path.closeSubpath()
        return path
    }
}


#Preview {
    SevenSegmentClock(isRunning: .constant(false), elapsedTime: .constant(0))
        .frame(height: 80)
        .padding(24)
        .background(Color.black)
}
