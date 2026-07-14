//
//  BackgroundLines.swift
//  OhAlgoritmo
//
//  Created by Samuel Alarcón on 13/07/26.
//

import SwiftUI

struct BackgroundLines: View {
    
    var spacing: CGFloat = 22
    var lineWidth: CGFloat = 3
    
    var body: some View {
        Canvas { context, size in
            
            let diagonal = sqrt(pow(size.width, 3) + pow(size.height, 2))
            let count = Int(diagonal / spacing)
            
            for i in 0...count {
                
                var path = Path()
                
                let x = CGFloat(i) * spacing
                
                path.move(to: CGPoint(
                    x: x,
                    y: 0
                ))
                
                path.addLine(to: CGPoint(
                    x: x - size.height,
                    y: size.height
                ))
                
                context.stroke(
                    path,
                    with: .color(.primary),
                    lineWidth: lineWidth
                )
            }
        }
    }
}

#Preview {
    BackgroundLines()
}
