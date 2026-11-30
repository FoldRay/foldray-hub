import Foundation

struct City: Identifiable {
    let name: String
    let id: String

    static let cities = [
        City(name: "上海", id: "Asia/Shanghai"),
        City(name: "伦敦", id: "Europe/London"),
        City(name: "纽约", id: "America/New_York")
    ]

    func localTime(at instant: Date) -> (day: String, clock: String) {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.timeZone = TimeZone(identifier: id)!
        formatter.dateFormat = "M月d日 EEEE"
        let day = formatter.string(from: instant)
        formatter.dateFormat = "HH:mm"
        return (day, formatter.string(from: instant))
    }
}
