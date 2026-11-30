import SwiftUI

@main
struct MeetingClock: App {
    var body: some Scene {
        Window("跨时区会议钟", id: "meeting-clock") {
            MeetingView()
        }
        .windowResizability(.contentSize)
    }
}

struct MeetingView: View {
    @State private var meeting = Date()

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            DatePicker("本地会议时间", selection: $meeting, displayedComponents: [.date, .hourAndMinute])
            Text(TimeZone.current.identifier)
                .font(.caption)
                .foregroundStyle(.secondary)
            Divider()
            ForEach(City.cities) { city in
                let time = city.localTime(at: meeting)
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(city.name).font(.headline)
                        Text(time.day).font(.subheadline).foregroundStyle(.secondary)
                    }
                    Spacer(minLength: 32)
                    Text(time.clock).font(.system(.title, design: .rounded)).monospacedDigit()
                }
                .accessibilityElement(children: .combine)
            }
        }
        .padding(24)
        .frame(minWidth: 360)
    }
}
