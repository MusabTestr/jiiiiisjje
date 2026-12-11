import SwiftUI
import AVFoundation

final class Speaker: ObservableObject {
    private let synthesizer = AVSpeechSynthesizer()

    func sayHello() {
        let utterance = AVSpeechUtterance(string: "مرحباً")
        utterance.voice = AVSpeechSynthesisVoice(language: "ar-SA")
        utterance.rate = 0.45
        synthesizer.stopSpeaking(at: .immediate)
        synthesizer.speak(utterance)
    }
}

struct ContentView: View {
    @StateObject private var speaker = Speaker()
    @State private var appeared = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.indigo, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 32) {
                Text("👋")
                    .font(.system(size: 72))
                    .scaleEffect(appeared ? 1 : 0.5)
                    .opacity(appeared ? 1 : 0)

                Text("مرحباً")
                    .font(.system(size: 64, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .scaleEffect(appeared ? 1 : 0.7)
                    .opacity(appeared ? 1 : 0)

                VStack(spacing: 14) {
                    Button("اسمعها بصوت") {
                        speaker.sayHello()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.white)
                    .foregroundStyle(.indigo)

                    Button("قلها مرة ثانية") {
                        appeared = false
                        withAnimation(.spring(response: 0.55, dampingFraction: 0.65)) {
                            appeared = true
                        }
                    }
                    .buttonStyle(.bordered)
                    .tint(.white)
                }
                .font(.headline)
                .opacity(appeared ? 1 : 0)
            }
            .padding()
        }
        .environment(\.layoutDirection, .rightToLeft)
        .onAppear {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.65)) {
                appeared = true
            }
        }
        .onTapGesture {
            speaker.sayHello()
        }
    }
}

#Preview {
    ContentView()
}
