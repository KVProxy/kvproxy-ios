# KVProxy

A lightweight Swift library for proxying your app’s network requests through the [KVProxy](https://kvproxy.com) platform.

**Requirements:** iOS 16.0+

---

## Installation

### Swift Package Manager

Add KVProxy to your project via Xcode:

1. **File → Add Package Dependencies…**
2. Enter the repository URL: `https://github.com/kvproxy/kvproxy-ios`
3. Choose the version you want, then add the **KVProxy** library to your app target.

---

## Quick Start

### 1. Initialize KVProxy

Call `KVProxyInitialize` once at app launch. That's it!

```swift
import KVProxy

func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
) -> Bool {
    KVProxyInitialize(projectId: "<YOUR_PROJECT_ID>")
    return true
}
```

### 2. (Optional) Set a custom identifier

To tag requests with a user or session ID, call `KVProxySetCustomId`:

```swift
KVProxySetCustomId("user_12345")
```

---

## Dashboard

Configure proxy rules, set rate limits, monotor usage, and more at:

**[https://kvproxy.com](https://kvproxy.com)**

---
