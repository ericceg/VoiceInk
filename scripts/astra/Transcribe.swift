import Foundation

/// Exercise the same audio path as VoiceInk without building the GUI.
@main
struct Transcribe {
    static func main() async {
        guard CommandLine.arguments.count == 2 else {
            print("Usage: astra-transcribe recording.wav")
            exit(2)
        }
        do {
            let text = try await AstraDictation.transcribe(
                audioURL: URL(fileURLWithPath: CommandLine.arguments[1]),
                language: nil, vocabulary: [], timeout: 60)
            print(text)
        } catch {
            FileHandle.standardError.write(Data((error.localizedDescription + "\n").utf8))
            exit(1)
        }
    }
}
