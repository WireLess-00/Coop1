import SwiftUI

struct QuestionnaireView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                VStack(spacing: 20) {
                    Text("Questionnaire")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.black)
                        .padding(.top, 24)
                    
                    Text("Page vide pour l'instant")
                        .font(.system(size: 15))
                        .foregroundColor(.black.opacity(0.6))
                        .padding(.vertical, 40)
                    
                    Button("Passer") {
                        dismiss()
                    }
                    .buttonStyle(PurpleButtonStyle())
                    .padding(.bottom, 24)
                }
                .background(Color.darkwhite)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.darkpurple, lineWidth: 3)
                )
                .shadow(color: Color.darkpurple.opacity(0.5), radius: 12, x: 0, y: 6)
                .padding(.horizontal, 28)
                
                Spacer()
            }
        }
    }
}

#Preview {
    QuestionnaireView()
}
