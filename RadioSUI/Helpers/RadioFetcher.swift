//
//  RadioFetcher.swift
//  RadioSUI
//
//  Created by brfsu on 24.04.2024.
//
import Foundation

public class RadioFetcher: ObservableObject {
    static let shared = RadioFetcher()
    private let MAX_HISTORY_SIZE = 10;
    
    @Published var isLoading = true
    @Published var efirs = [EfirM]()
    @Published var favEfirs = [EfirM]()
    @Published var recentEfirs = [EfirM]()
    @Published var searchText = ""
    
    private let favouritesKey = "favourites"
    private let recentKey = "recentStations"
    
    var filteredEfirs: [EfirM] {
        if searchText.isEmpty {
            return efirs
        } else {
            return efirs.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    init() {
        load()
    }
    
    private func load() {
        isLoading = true
        guard let url = URL(string: "https://de1.api.radio-browser.info/json/stations/bycodec/aac?limit=60&order=clocktrend&hidebroken=true") else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            do {
                if let data = data {
                    let decodedLists = try JSONDecoder().decode([EfirM].self, from: data)
                    DispatchQueue.main.async {
                        self.efirs = decodedLists.filter { !$0.name.isEmpty && $0.imageUrl.absoluteString != "https://i.postimg.cc/dVhrFLff/temp-Image-Ox-S6ie.avif" }
                        self.isLoading = false
                        self.loadFavourites()
                        self.loadRecentStations()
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
    
    func saveFavourites(_ favEfirs: [EfirM]) {
        let favStrArr = favEfirs.map({ $0.name })
        UserDefaults.standard.set(favStrArr, forKey: favouritesKey)
        UserDefaults.standard.synchronize()
    }
    
    func saveRecentStations(_ recentEfirs: [EfirM]) {
        let recentStrArr = recentEfirs.map({ $0.name })
        UserDefaults.standard.set(recentStrArr, forKey: recentKey)
        UserDefaults.standard.synchronize()
    }
        
    private func loadFavourites() {
        let favStrArr = UserDefaults.standard.array(forKey: favouritesKey) as? [String] ?? []
        let efirsStrArr = self.efirs.map({ $0.name })
        let newFavStrArr = favStrArr.filter { efirsStrArr.contains($0) }
        let newfavArr = efirs.filter { newFavStrArr.contains($0.name) }
        self.favEfirs = newfavArr
    }
    
    private func loadRecentStations() {
        let recentStrArr = UserDefaults.standard.array(forKey: recentKey) as? [String] ?? []
        let efirsStrArr = self.efirs.map({ $0.name })
        let newRecentStrArr = recentStrArr.filter { efirsStrArr.contains($0) }
        let newRecentArr = efirs.filter { newRecentStrArr.contains($0.name) }
        self.recentEfirs = Array(newRecentArr.prefix(10))
    }
    
    func addToRecent(efir: EfirM) {
        recentEfirs.removeAll { $0.name == efir.name }
        recentEfirs.insert(efir, at: 0)
        if recentEfirs.count > MAX_HISTORY_SIZE {
            recentEfirs = Array(recentEfirs.prefix(MAX_HISTORY_SIZE))
        }
        saveRecentStations(recentEfirs)
    }
    
    func favAdd(efir: EfirM) {
        if !favEfirs.contains(where: { $0.name == efir.name }) {
            favEfirs.append(efir)
            saveFavourites(favEfirs)
        }
    }

    func favDel(efir: EfirM) {
        favEfirs.removeAll { $0.name == efir.name }
        saveFavourites(favEfirs)
    }
}
