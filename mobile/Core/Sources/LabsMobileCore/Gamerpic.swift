import Foundation

/// Builds the legacy Xbox 360 gamerpic tile key stored in the modern
/// profile setting. The archive at xboxgamer.pics addresses each picture
/// as titles/<title ID>/<pic ID>.png; the setting value is the title ID
/// followed by the pic ID zero-padded to eight characters, twice.
public enum Xbox360Gamerpic {
    public static func tileKey(fromPicURL input: String) throws -> String {
        var text = input.trimmingCharacters(in: .whitespacesAndNewlines)
        if let cut = text.firstIndex(of: "?") { text = String(text[..<cut]) }
        if let cut = text.firstIndex(of: "#") { text = String(text[..<cut]) }
        while text.hasSuffix("/") { text = String(text.dropLast()) }
        let parts = text.split(separator: "/", omittingEmptySubsequences: false).map(String.init)
        guard let last = parts.last, !last.isEmpty else { throw LabsError.message("Could not parse a title ID and pic ID from that link.") }
        var pic = last
        if pic.hasSuffix(".png") { pic = String(pic.dropLast(4)) }
        let title = parts.count > 1 ? parts[parts.count - 2] : ""
        guard !title.isEmpty, !pic.isEmpty else { throw LabsError.message("Could not parse a title ID and pic ID from that link.") }
        guard pic.count <= 8 else { throw LabsError.message("Pic ID \(pic) is longer than 8 characters.") }
        let padded = String(repeating: "0", count: 8 - pic.count) + pic
        return title + padded + padded
    }
}
