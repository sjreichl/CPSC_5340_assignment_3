//
//  FactsView.swift
//  assignment_3
//
//  Created by Troy David on 3/31/26.
//

import SwiftUI

struct FactView: View {
    
    @EnvironmentObject var results: APIResultsViewModel
    
    var body: some View {
        VStack{
            Text("Cat Fact:")
            Text(results.fact)
                .onAppear {
                    results.fetchCatFact()
                }
            Button(action: results.fetchCatFact) {
                Text("reload cat fact")
            }
        }
    }
    
}


#Preview {
    FactView()
        .environmentObject(APIResultsViewModel())
}
