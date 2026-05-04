import ArgumentParser
import Shamagotchi

@main
struct Shamagotchi: ParsableCommand {
  static let configuration = CommandConfiguration(
    commandName: "sham",
    version: PackageMetadata.version
  )

  mutating func run() throws {
    print("Hello, world!")
  }
}
