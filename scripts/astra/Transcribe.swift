import Foundation

/// Exercise the same audio path as VoiceInk without building the GUI.
@main
struct Transcribe {
    static func main() async {
        let raw = CommandLine.arguments.dropFirst().first == "--raw"
        guard CommandLine.arguments.count == (raw ? 3 : 2) else {
            print("Usage: astra-transcribe [--raw] recording.wav")
            exit(2)
        }
        do {
            let text = try await AstraDictation.transcribe(
                audioURL: URL(fileURLWithPath: CommandLine.arguments[raw ? 2 : 1]),
                language: nil, vocabulary: [], timeout: 60, verbatim: raw)
            print(text)
        } catch {
            FileHandle.standardError.write(Data((error.localizedDescription + "\n").utf8))
            exit(1)
        }
    }
}
