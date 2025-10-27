//
//  ContentView.swift
//  MyMap
//
//  Created by Takayama on 2025/10/25.
//

import SwiftUI

struct ContentView: View {
    @State var inputText: String = ""
    
    @State var displaySearchKey: String = ""
    
    @State var displayMaptype: MapType = .standard
    
    var body: some View {
        VStack {
            TextField("キーワード", text: $inputText, prompt: Text("キーワードを入力して下さい"))
                .onSubmit {
                    displaySearchKey = inputText
                }
                .padding()
            ZStack(alignment: .bottomTrailing) {
                MapView(searchKey: displaySearchKey, mapType: displayMaptype)
                Button {
                    if displayMaptype == .standard {
                        displayMaptype = .satellite
                    }
                    else if displayMaptype == .satellite {
                        displayMaptype = .hybrid
                    }
                    else {
                        displayMaptype = .standard
                    }
                } label: {
                    Image(systemName: "map")
                        .resizable()
                        .frame(width: 35.0, height: 35.0)
                }
                .padding(.trailing, 20.0)
                .padding(.bottom, 30.0)
            }
        }
    }
}

#Preview {
    ContentView()
}
