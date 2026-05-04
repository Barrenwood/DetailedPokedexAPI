//
//  DevIcon.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/27/26.
//

import SwiftUI

struct DevIcon: View {
    let developer: Developers
    var body: some View {
            ZStack(alignment: .bottom){
                Image(developer.Image)
                    .resizable()
                    .scaledToFit()
                    .padding(.bottom, 15)
                Text(developer.rawValue)
                    .font(.caption)
            }
            .frame(width: 120, height: 120)
            .padding(5)
            .background(.gray)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    DevIcon(developer: .Dev1)
}
