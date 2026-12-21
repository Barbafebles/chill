import Testing
@testable import chill

@Test func rateIsBytesPerSecond() {
    #expect(SystemMetrics.rate(current: 3000, previous: 1000, seconds: 2) == 1000)
}

@Test func rateIsZeroWhenCounterResets() {
    #expect(SystemMetrics.rate(current: 10, previous: 5000, seconds: 1) == 0)
}

@Test func rateIsZeroWithoutElapsedTime() {
    #expect(SystemMetrics.rate(current: 2, previous: 1, seconds: 0) == 0)
}

@Test func bytesUseReadableUnits() {
    #expect(SystemMetrics.formatBytes(512) == "512 B/s")
    #expect(SystemMetrics.formatBytes(2048) == "2.0 KB/s")
    #expect(SystemMetrics.formatBytes(3_145_728) == "3.0 MB/s")
}

@Test func memoryReadingIsCoherent() {
    let memory = SystemMetrics.shared.getMemoryUsage()
    #expect(memory.totalGB > 0)
    #expect((0...100).contains(memory.percentage))
}

@Test func processListRespectsLimit() {
    #expect(SystemMetrics.shared.getTopProcesses(limit: 3).count <= 3)
}
