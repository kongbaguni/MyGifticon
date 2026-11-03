//
//  HomePlaceHolderView.swift
//  MyGifticon
//
//  Created by Changyeol Seo on 10/27/25.
//

import SwiftUI
import Lottie

struct PlaceHolderData {
    let lottieName1 : String
    let lottieName2 : String?
    let title:Text?
    let desc:Text?
}

struct HomePlaceHolderView: View {
    static let placeHolder1 : HomePlaceHolderView = .init(
        data: .init(lottieName1: "Gift",
                    lottieName2: "Barcode scanning",
                    title: Text("home placeholder title"),
                    desc:  Text("home placeholder description")
    ))
    static let placeHolder2 : HomePlaceHolderView = .init(
        data: .init(lottieName1: "Gift",
                    lottieName2: nil,
                    title: nil,
                    desc: nil
    ))
        
    let data:PlaceHolderData
    
    var body: some View {
        HStack {
            VStack (alignment: .leading) {
                ZStack {
                    LottieView(animation: .named(data.lottieName1))
                        .playing(loopMode: .playOnce)
                        .resizable()
                        .scaledToFit()
                    if let name = data.lottieName2 {
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                LottieView(animation: .named(name))
                                    .playing(loopMode: .playOnce)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 100)
                                    .padding(20)
                                    .background {
                                        RoundedRectangle(cornerRadius: 20)
                                            .fill(Color.white)
                                    }
                            }
                        }.padding(20)
                    }
                }

//                Image("icon")
//                    .resizable()
//                    .scaledToFit()
                data.title
                    .font(.title)
                
                data.desc
            }
            Spacer()
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 10)
                .fill(.secondary.opacity(0.4))
        }
        .padding()
    }
}

#Preview {
    HomePlaceHolderView.placeHolder1
}
