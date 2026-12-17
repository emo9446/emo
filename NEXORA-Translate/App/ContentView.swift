import SwiftUI

struct ContentView: View {
    @State private var input = ""
    @State private var output = ""
    @State private var target = "Spanish"

    private let languages = [
        "Spanish", "English", "Chinese",
        "French", "Japanese", "Korean",
        "Portuguese", "German", "Italian"
    ]

    var body: some View {
        NavigationStack {
            VStack(spacing: 22) {
                Text("NEXORA")
                    .font(.system(size: 15, weight: .bold))
                    .tracking(5)
                    .foregroundStyle(.indigo)

                Text("Translate")
                    .font(.largeTitle.bold())

                Picker("Target language", selection: $target) {
                    ForEach(languages, id: \.self) {
                        Text($0)
                    }
                }
                .pickerStyle(.menu)

                TextEditor(text: $input)
                    .frame(height: 160)
                    .padding(10)
                    .background(.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                Button {
                    output = "Translation service will be connected next."
                } label: {
                    Label("Translate", systemImage: "sparkles")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundStyle(.white)
                        .background(.indigo)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                Text(output.isEmpty ? "Your translation will appear here." : output)
                    .frame(maxWidth: .infinity, minHeight: 100, alignment: .topLeading)
                    .padding()
                    .background(.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                Spacer()
            }
            .padding()
            .navigationBarHidden(true)
        }
    }
}
