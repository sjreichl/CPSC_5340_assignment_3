//
//  ApiResultsViewModel.swift
//  assignment_3
//
//  Created by Troy David on 3/31/26.
//

import Foundation

class APIResultsViewModel: ObservableObject {
    @Published var fact: String = "loading..."
    @Published var pic: CatPic = CatPic(id: "", url: "")
    
    func fetchCatFact() {
        let baseURL = "https://meowfacts.herokuapp.com"
        
        guard var components = URLComponents(string: baseURL) else { return }
        guard let url = components.url else { return }
    
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            guard error == nil else {
                print("Error \(error!)")
                return
            }
            guard let data = data else {
                print("no data returned")
                return
            }
            
            do {
                let response = try JSONDecoder().decode(CatFacts.self, from: data)
                DispatchQueue.main.async {
                    self.fact = response.data[0]
                }
            } catch {
                print("decoding error \(error)")
            }
        }
        task.resume()
    }
    
    func fetchCatPic() {
        let baseURL = "https://cataas.com/cat"
        
        guard var components = URLComponents(string: baseURL) else { return }
        components.queryItems = [
            URLQueryItem(name: "json", value: "true")
        ]
        
        guard let url = components.url else { return }
    
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            guard error == nil else {
                print("Error \(error!)")
                return
            }
            guard let data = data else {
                print("no data returned")
                return
            }
            
            do {
                let response = try JSONDecoder().decode(CatPic.self, from: data)
                DispatchQueue.main.async {
                    self.pic = response
                }
            } catch {
                print("decoding error \(error)")
            }
        }
        task.resume()
    }
}
