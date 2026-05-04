//
//  DeveloperView.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/27/26.
//

import SwiftUI

struct DeveloperView: View {
    var body: some View {
        ZStack {
            Image(.labBackground)
                .resizable()
                .background(.gray)
                .ignoresSafeArea(edges:.all)
            VStack{
                LazyHGrid(rows: Array(repeating: GridItem(), count: 1)) {
                    ForEach(Developers.allCases){
                        dev in DevIcon(developer: dev)
                    }
                }
                Text("Come meet the team!")
                Image(systemName: "person.3.fill")
                Text("This team of up and coming developers is taking the world by storm. Working on massive multi-million dollar projects, this is the latest in their ever-growing list of achievements. Stay tuned for more from this exciting team.")
                    .multilineTextAlignment(.center)
            }
        }
    }
}
#Preview {
    DeveloperView()
}
