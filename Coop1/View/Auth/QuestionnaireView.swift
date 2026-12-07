//
//  QuestionnaireView.swift
//  Coop1
//
//  Created by apprenant84 on 04/12/2026.
//

import SwiftUI

struct QuestionnaireView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Questionnaire")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.darkwhite)
                    .padding(.top, 40)
                
                Spacer()
                
                Text("Page vide pour l'instant")
                    .foregroundColor(.gray)
                
                Spacer()
                
                Button("Passer") {
                    dismiss()
                }
                .buttonStyle(PurpleButtonStyle())
                .padding(.bottom, 30)
            }
            .padding()
        }
    }
}

#Preview {
    QuestionnaireView()
}
