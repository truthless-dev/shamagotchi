/// Wrapper around properties used to represent pet stats.
///
/// Automatically prevent some stat-related errors by ensuring that
/// a stat is never below the minimum or above the maximum allowed,
/// including during decoding.
///
/// ## Usage
///
/// ```swift
/// import Foundation
/// import Shamagotchi
/// struct Creature: Codable {
///   @StatProperty var energy = Stat.energy.defaultValue()
/// }
/// var creature = Creature()
/// print(creature.energy) // 100
/// creature.energy = -1_000_000
/// print(creature.energy) // 0
/// let data = """
///   {
///     "energy": 1000000
///   }
///   """.data(using: .utf8)!
/// let decodedCreature = try! JSONDecoder().decode(Creature.self, from: data)
/// print(decodedCreature.energy) // 100
/// ```
@propertyWrapper
struct StatProperty: Codable {
  private var stat: StatValue
  var wrappedValue: StatValue {
    get { stat }
    set { stat = min(max(newValue, Stat.min), Stat.max) }
  }

  init(wrappedValue: StatValue) {
    stat = min(max(wrappedValue, Stat.min), Stat.max)
  }

  init(from decoder: Decoder) throws {
    let container = try decoder.singleValueContainer()
    let value = try container.decode(StatValue.self)
    stat = min(max(value, Stat.min), Stat.max)
  }

  func encode(to encoder: Encoder) throws {
    var container = encoder.singleValueContainer()
    try container.encode(stat)
  }
}
