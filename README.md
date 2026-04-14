# PulseKit 🚀

A lightweight, developer-friendly iOS performance monitoring SDK built with modern Swift concurrency.

PulseKit helps you detect performance issues such as **main thread blocking, memory usage spikes, and app launch time**, enabling better app stability and user experience.

---

## ✨ Features

* 🚀 App launch time tracking
* 🧵 Main thread blocking detection
* 🧠 Memory usage monitoring
* 📱 Screen tracking support
* ⚡ Built with Swift Concurrency (actors, structured tasks)
* 📦 Distributed via Swift Package Manager

---

## 🏗 Architecture

PulseKit is designed with a modular and scalable architecture:

* **Facade API (`PulseKit`)** → Simple public interface
* **Core Manager (`PulseManager`)** → Coordinates all trackers
* **Trackers**

  * `LaunchTracker`
  * `MemoryTracker`
  * `ThreadMonitor`

Key principles:

* Minimal public API surface
* Thread-safe design using Swift concurrency
* Separation of concerns

---

## 📦 Installation

### Swift Package Manager

Add PulseKit to your project:

```swift
.package(url: "https://github.com/rssathishsundarraj/PulseKit.git", from: "1.0.0")
```

---

## 🚀 Usage

### Initialize SDK

```swift
import PulseKit

PulseKit.start()
```

---

### Track Screens

```swift
PulseKit.trackScreen("HomeView")
```

---

## 🧪 Demo Scenarios

PulseKit includes a demo app to simulate real-world performance issues:

### 1. Main Thread Freeze

Simulate UI blocking:

```swift
while Date().timeIntervalSince(start) < 1.0 { }
```

### 2. Memory Spike

Allocate memory to observe usage:

```swift
Data(count: 1024 * 200)
```

### 3. Screen Tracking

```swift
PulseKit.trackScreen("StressTestView")
```

---

## 📊 Example Output

```
[PulseKit] PulseKit started
[PulseKit] App Launch Time: 0.85 seconds
[PulseKit] Screen tracked: HomeView
[PulseKit] ⚠️ Main thread blocked: 1.0s
[PulseKit] Memory Usage: 120 MB
```

---

## 🧠 Design Decisions

* **Swift Concurrency First**
  Uses `Task` and actors instead of legacy threading (GCD, locks)

* **No Shared Mutable State**
  Avoids data races by isolating state within tasks

* **Startup Noise Filtering**
  Ignores false positives during app launch

* **Log Throttling**
  Prevents repeated logs for the same issue

---

## 🔥 Roadmap

* [ ] Structured event pipeline
* [ ] JSON export for logs
* [ ] Remote monitoring support
* [ ] In-app performance dashboard
* [ ] FPS monitoring

---

## 🤝 Contributing

Contributions are welcome!

* Fork the repo
* Create a feature branch
* Submit a PR

---

## 📄 License

MIT License

---

## 👨‍💻 Author

Developed by Sathish Kumar RS

---

## ⭐ Why PulseKit?

PulseKit is not just a demo — it demonstrates:

* SDK design principles
* Performance engineering mindset
* Modern Swift concurrency usage
* Real-world debugging scenarios

---

## 📬 Feedback

If you find this useful, consider giving a ⭐ on GitHub!
