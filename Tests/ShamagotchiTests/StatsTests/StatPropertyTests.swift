import XCTest

@testable import Shamagotchi

class StatPropertyTests: XCTestCase {
  private struct StatPropertyConsumer: Codable {
    @StatProperty var stat: StatValue = Stat.energy.defaultValue()
  }

  /// Helper method for comparing StatValues.
  ///
  /// Assert that two values are equal, within an acceptable margin
  /// of error. If they are not close enough, the test fails.
  ///
  /// - Parameters:
  ///   - lhs: The first value to compare.
  ///   - rhs: The second value to compare.
  ///   - errorMessage: The message shown if the assertion fails.
  func assertAlmostEqual(_ lhs: StatValue, _ rhs: StatValue, _ errorMessage: String) {
    XCTAssertEqual(lhs, rhs, accuracy: 0.001, errorMessage)
  }

  func testStatCannotBeSetAboveMax() {
    var obj = StatPropertyConsumer()
    obj.stat = Stat.max + 1
    let expected = Stat.max
    let actual = obj.stat
    assertAlmostEqual(actual, expected, "Stat became \(actual), but max is \(expected).")
  }

  func testStatCannotBeSetBelowMin() {
    var obj = StatPropertyConsumer()
    obj.stat = Stat.min - 1
    let expected = Stat.min
    let actual = obj.stat
    assertAlmostEqual(actual, expected, "Stat became \(actual), but min is \(expected).")
  }

  func testCannotInstantiateWithOverMaxStat() {
    let obj = StatPropertyConsumer(stat: Stat.max + 1)
    let expected = Stat.max
    let actual = obj.stat
    assertAlmostEqual(
      actual, expected, "Instance created with stat \(actual), but max is \(expected).")
  }

  func testCannotInstantiateWithUnderMinStat() {
    let obj = StatPropertyConsumer(stat: Stat.min - 1)
    let expected = Stat.min
    let actual = obj.stat
    assertAlmostEqual(
      actual, expected, "Instance created with stat \(actual), but min is \(expected).")
  }

  func testDecodingOverMaxValueResultsInMaxStat() {
    let jsonWithOverMaxStat = """
      {
        "stat": \(Stat.max + 1)
      }
      """.data(using: .utf8)!
    let obj = try! JSONDecoder().decode(StatPropertyConsumer.self, from: jsonWithOverMaxStat)
    let expected = Stat.max
    let actual = obj.stat
    assertAlmostEqual(actual, expected, "Stat was decoded as \(actual), but max is \(expected).")
  }

  func testDecodingUnderMinValueResultsInMinStat() {
    let jsonWithUnderMinStat = """
      {
        "stat": \(Stat.min - 1)
      }
      """.data(using: .utf8)!
    let obj = try! JSONDecoder().decode(StatPropertyConsumer.self, from: jsonWithUnderMinStat)
    let expected = Stat.min
    let actual = obj.stat
    assertAlmostEqual(actual, expected, "Stat was decoded as \(actual), but min is \(expected).")
  }

  func testEncodingStatProducesAtomicStatValue() {
    let obj = StatPropertyConsumer(stat: 50)
    do {
      let data = try JSONEncoder().encode(obj)
      let expected = "{\"stat\":50}"
      let actual = String(data: data, encoding: .utf8)!
      XCTAssertEqual(actual, expected, "Expected '\(expected)'. Got '\(actual)'.")
    } catch {
      XCTFail("Failed to encode \(obj): \(error)")
    }
  }
}
