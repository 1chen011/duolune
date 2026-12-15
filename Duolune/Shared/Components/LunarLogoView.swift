
import SwiftUI

struct LunarLogoView: View {
    var size: CGFloat = 120
    var illuminatedCount: Int = 15
    var animateOnAppear: Bool = false

    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    @State private var displayedCount = 0

    private let barCount = 15

    private let rhythm: [CGFloat] = [
        0.80, 1.00, 0.75, 1.00, 0.85,
        1.00, 0.70, 1.00, 0.80, 1.00,
        0.75, 1.00, 0.85, 1.00, 0.80
    ]

    // MARK: - Configuration

    private var activeCount: Int {
        min(max(illuminatedCount, 0), barCount)
    }

    private let breathingDuration: Double = 3.6
    private let minimumBreathingScale: CGFloat = 0.86

    // MARK: - Body

    var body: some View {
        TimelineView(
            .animation(
                minimumInterval: 1.0 / 30.0,
                paused: reduceMotion
            )
        ) { timeline in
            GeometryReader { geometry in
                let side = min(
                    geometry.size.width,
                    geometry.size.height
                )

                let spacing = side * 0.053
                let center = side / 2

                let start = center
                    - spacing * CGFloat(barCount - 1) / 2

                ZStack {
                    ForEach(0..<barCount, id: \.self) { index in
                        let normalized = CGFloat(index - 7) / 7

                        let circularHeight = sqrt(
                            max(0, 1 - normalized * normalized)
                        )

                        let barHeight = max(
                            side * 0.07,
                            side * 0.80
                                * circularHeight
                                * rhythm[index]
                        )

                        let isIlluminated =
                            index >= barCount - displayedCount

                        Capsule()
                            .fill(
                                isIlluminated
                                    ? AppColors.moonMist
                                    : AppColors.periwinkle.opacity(0.25)
                            )
                            .frame(
                                width: max(2, side * 0.025),
                                height: barHeight
                            )
                            .scaleEffect(
                                x: 1,
                                y: isIlluminated && !reduceMotion
                                    ? breathingScale(
                                        for: index,
                                        at: timeline.date
                                    )
                                    : 1
                            )
                            .position(
                                x: start + CGFloat(index) * spacing,
                                y: center
                            )
                    }
                }
                .frame(width: side, height: side)
                .frame(
                    width: geometry.size.width,
                    height: geometry.size.height
                )
            }
        }
        .frame(width: size, height: size)
        .task(id: activeCount) {
            await animateIllumination()
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Duolune lunar rhythm logo")
    }

    // MARK: - Breathing Animation

    private func breathingScale(
        for index: Int,
        at date: Date
    ) -> CGFloat {
        // Offset different bars to create a natural rhythm.
        let delay: Double

        if index.isMultiple(of: 3) {
            delay = -2.4
        } else if !index.isMultiple(of: 2) {
            delay = -1.2
        } else {
            delay = 0
        }

        let elapsed = date.timeIntervalSinceReferenceDate
        let progress = (elapsed + delay) / breathingDuration

        // Smooth oscillation between 0.86 and 1.0.
        let wave = (1 + cos(2 * Double.pi * progress)) / 2

        return minimumBreathingScale
            + (1 - minimumBreathingScale) * CGFloat(wave)
    }

    // MARK: - Sequential Illumination

    @MainActor
    private func animateIllumination() async {
        guard animateOnAppear && !reduceMotion else {
            displayedCount = activeCount
            return
        }

        displayedCount = 0

        await Task.yield()

        guard !Task.isCancelled else { return }

        guard activeCount > 0 else { return }

        for count in 1...activeCount {
            guard !Task.isCancelled else { return }

            withAnimation(.easeInOut(duration: 0.45)) {
                displayedCount = count
            }

            do {
                try await Task.sleep(
                    for: .milliseconds(65)
                )
            } catch {
                return
            }
        }
    }
}

// MARK: - Preview

#Preview {
    ZStack {
        AppColors.background
            .ignoresSafeArea()

        VStack(spacing: AppSpacing.xl) {
            LunarLogoView(
                size: 150,
                illuminatedCount: 15,
                animateOnAppear: true
            )

            LunarLogoView(
                size: 100,
                illuminatedCount: 8
            )

            LunarLogoView(
                size: 64,
                illuminatedCount: 3
            )
        }
    }
}
