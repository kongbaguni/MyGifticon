//
//  ToggleURLEditView.swift
//  MyGifticon
//
//  Created by 서창열 on 12/1/26.
//

import SwiftUI

struct ToggleURLEditView : View {
    let title:String
    @Binding var url : String
    @State var isEdit:Bool = false
    var body: some View {
        HStack {
            if isEdit {
                TextField(title, text: $url)
                    .textFieldStyle(.roundedBorder)
                Button {
                    isEdit = false
                } label: {
                    Image(systemName: "return")
                }
            } else {
                Button {
                    if let url = URL(string: url) {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    Text(url)
                }

                Button {
                    isEdit = true
                } label: {
                    Image(systemName: "pencil")
                }
                Spacer()
            }
        }
    }
}

#Preview {
    ToggleURLEditView(title: "test", url: .constant("aaa"))
}
