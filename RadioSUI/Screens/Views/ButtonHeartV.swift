//
//  ButtonHeartV.swift
//  RadioSUI
//
//  Created by Матвей on 12.11.2025.
//

import SwiftUI

struct ButtonHeartV: View {
    let efir: EfirM
    @ObservedObject var fetcher: RadioFetcher
    
    var body: some View {
        Button(action: {
            withAnimation {
                if fetcher.favEfirs.contains(where: { $0.name == efir.name }) {
                    fetcher.favDel(efir: efir)
                } else {
                    fetcher.favAdd(efir: efir)
                }
                fetcher.saveFavourites(fetcher.favEfirs)
            }
        }) {
            Image(systemName: fetcher.favEfirs.contains(where: { $0.name == efir.name }) ? "heart.fill" : "heart")
                .resizable()
                .scaledToFit()
                .frame(width: 35, height: 35)
                .padding(16)
                .foregroundColor(fetcher.favEfirs.contains(where: { $0.name == efir.name }) ? .red : .black)
                .background(Circle().fill(Color.white))
                .shadow(radius: 3)
        }
    }
}
