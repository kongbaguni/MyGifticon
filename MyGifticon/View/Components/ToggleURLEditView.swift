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
                TextEditor(text: $url)
                    .textEditorStyle(.automatic)
                    .padding(8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                    )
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
        }.padding(.vertical, 5)
    }
}

#Preview {
    VStack {
        ToggleURLEditView(title: "test", url: .constant("aaa"))
        Spacer()
    }
}
