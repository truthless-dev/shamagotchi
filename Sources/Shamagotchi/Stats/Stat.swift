/// Metadata regarding pets' stats.
public enum Stat {
  /// How clean the pet is.
  case cleanliness

  /// How energized the pet is.
  case energy

  /// How hungry the pet is.
  ///
  /// Unlike other stats, a lower hunger value makes a pet more happy,
  /// and a higher one makes it less happy.
  case hunger

  /// The lowest possible value a stat can have.
  public static let min: StatValue = 0

  /// The highest possible value a stat can have.
  public static let max: StatValue = 100

  /// Get the default value for a particular stat.
  ///
  /// Default values are those that make the happiest pet. For stats
  /// that want a low value, it is `Stat.min`. For stats that want a
  /// high value, it is `Stat.max`.
  public func defaultValue() -> StatValue {
    switch self {
    case .cleanliness: Self.max
    case .energy: Self.max
    case .hunger: Self.min
    }
  }
}
