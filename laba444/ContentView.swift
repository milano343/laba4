import SwiftUI

let imageWidth = 120.0

struct PortfolioView: View {
    @State private var notes = ""
    @State private var showAlert = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                Image("avatar")
                    .resizable()
                    .scaledToFit()
                    .frame(width: imageWidth, height: 120)
                    .clipShape(Rectangle())
                    .overlay(Rectangle().stroke(Color.black.opacity(0.3), lineWidth: 4))
                    .shadow(radius: 10)
                    .padding(.top, 10)

                Text("Максим")
                    .font(.title)
                    .fontWeight(.bold)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Вік: 19 рочків")
                    Text("Навчаюсь у: НЛТУ")
                    Text("Курс: 3 курс ІПЗ")
                }
                .font(.headline)
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 5)
                .padding(.horizontal)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Відгук:")
                        .font(.caption)
                        .foregroundColor(.black)

                    TextField("Введіть відгук", text: $notes)
                        .textFieldStyle(.roundedBorder)

                    Button(action: {
                        showAlert = true
                    }) {
                        Text("Зберегти")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(15)
                            .background(Color.red)
                            .cornerRadius(10)
                    }
                    .padding(.top, 100)
                    .alert("Мої дані", isPresented: $showAlert) {
                        Button("OK", role: .cancel) {}
                    } message: {
                        Text("""
                        Ім’я: Максим
                        Вік: 19 років
                        Навчаюсь у: НЛТУ
                        Курс: 3 курс ІПЗ
                        
                        Коментар: \(notes)
                        """)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 30)

                Spacer()
            }
        }
        .background( LinearGradient( gradient: Gradient(colors: [Color.orange.opacity(0.8), Color.white]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        )
    }
}

#Preview {
    PortfolioView()
}
