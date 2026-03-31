//
//  PicsView.swift
//  assignment_3
//
//  Created by Troy David on 3/31/26.
//

import SwiftUI

struct PicView: View {
    
    @EnvironmentObject var results: APIResultsViewModel
    
    var body: some View {
        VStack{
            Text("Cat Picture:")
            AsyncImage(url: URL(string: results.pic.url)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } placeholder: {
                
            }
                .onAppear {
                    results.fetchCatPic()
                }
            Button(action: results.fetchCatPic) {
                Text("reload cat picture")
            }
        }
    }
    
}


#Preview {
    PicView()
        .environmentObject(APIResultsViewModel())
}
