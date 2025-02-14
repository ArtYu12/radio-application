//
//  RadioFetcher.swift
//  RadioSUI
//  Created by brfsu on 24.04.2024.
//
import Foundation

public class RadioFetcher: ObservableObject {
    @Published var efirs = [EfirM]()
    @Published var isLoading = true
    
    init() {
        load()
    }
    
    func load() {
        isLoading = true
        let url = URL(string: "https://de1.api.radio-browser.info/json/stations/bycodec/aac?limit=60&order=clocktrend&hidebroken=true")
        
        URLSession.shared.dataTask(with: url!) { data, response, error in
            do {
                if let data = data {
                    let decodedLists = try JSONDecoder().decode([EfirM].self, from: data)
                    DispatchQueue.main.async {
                        self.efirs = decodedLists.filter { !$0.name.isEmpty && $0.imageUrl.absoluteString != "https://i.postimg.cc/dVhrFLff/temp-Image-Ox-S6ie.avif" }
                            self.isLoading = false
                    }
                } else {
                    print("no data.")
                    DispatchQueue.main.async {
                        self.isLoading = false
                    }
                }
            } catch {
                print("error.")
                DispatchQueue.main.async {
                    self.isLoading = false
                }
            }
        }.resume()
    }
}
