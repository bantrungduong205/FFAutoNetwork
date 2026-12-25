import SwiftUI

struct ContentView: View {
    @State private var isRunning = false
    @State private var simulatedBlocked = false
    @State private var seconds = 2.5
    @State private var task: Task<Void, Never>?

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 24) {
                Text("FF AUTO NETWORK")
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                Text(simulatedBlocked ? "SIMULATED: BLOCKED" : "SIMULATED: CONNECTED")
                    .font(.headline)
                    .foregroundStyle(simulatedBlocked ? .red : .green)

                Text(String(format: "%.1f", seconds))
                    .font(.system(size: 64, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(.white)

                Text("2.5 seconds blocked / 2.5 seconds connected")
                    .font(.footnote)
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)

                Button(isRunning ? "STOP" : "START") {
                    isRunning ? stopCycle() : startCycle()
                }
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(isRunning ? Color.red : Color.green)
                .clipShape(RoundedRectangle(cornerRadius: 14))

                Text("Demo only: this prototype does not block Free Fire or any app's network.")
                    .font(.caption)
                    .foregroundStyle(.orange)
                    .multilineTextAlignment(.center)
            }
            .padding(24)
        }
        .onDisappear { stopCycle() }
    }

    private func startCycle() {
        guard !isRunning else { return }
        isRunning = true
        task = Task {
            while !Task.isCancelled {
                await setState(blocked: true)
                if await countdown(seconds: 2.5) == false { break }
                await setState(blocked: false)
                if await countdown(seconds: 2.5) == false { break }
            }
            await MainActor.run {
                isRunning = false
                simulatedBlocked = false
                seconds = 2.5
            }
        }
    }

    private func countdown(seconds duration: Double) async -> Bool {
        let steps = 25
        for step in 0..<steps {
            if Task.isCancelled { return false }
            try? await Task.sleep(nanoseconds: 100_000_000)
            if Task.isCancelled { return false }
            await MainActor.run {
                seconds = max(0, duration - Double(step + 1) / 10)
            }
        }
        return true
    }

    @MainActor
    private func setState(blocked: Bool) {
        simulatedBlocked = blocked
        seconds = 2.5
    }

    private func stopCycle() {
        task?.cancel()
        task = nil
        isRunning = false
        simulatedBlocked = false
        seconds = 2.5
    }
}
