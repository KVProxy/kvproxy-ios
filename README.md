# KVProxy

- Secure your API keys.
- Ship your mobile app.
- Skip the backend headache.

KVProxy is a lightweight Swift library that routes your app’s network requests through the [KVProxy](https://kvproxy.com) platform. _You never have to embed third-party API keys in your mobile app again._

If your app talks directly to services like OpenAI, Anthropic, Stripe, SendGrid, or any API that requires a secret key, KVProxy lets you keep those secrets off the device without standing up and maintaining your own proxy server.

If you’ve ever thought:

> “I know I shouldn’t put this key in the app… but I don’t want to build a server.”

KVProxy is for you!

Check out our **[iOS Demo project](https://github.com/KVProxy/kvproxy-ios-demo)** to see how to integrate KVProxy with a **single line of code.**

---

## Why KVProxy?

**Mobile apps should never ship secret API keys.**

But building and maintaining your own backend proxy can feel like overkill — especially for small teams, indie developers, or early-stage products.

KVProxy gives you:

- Secure server-side API key storage
- Automatic request rewriting and forwarding
- Usage monitoring and rate limiting
- Zero custom backend infrastructure
- A single line of initialization code

You keep writing normal `URLSession` requests and using third-party libraries as usual (without the API keys.)

KVProxy handles the rest.

---

## How It Works

1. Your app makes a network request as usual.
2. KVProxy intercepts the request.
3. The request is routed through the KVProxy platform.
4. Your secret API keys are securely injected server-side.
5. The third-party API responds — and your app receives the result.

Your keys never live in the binary.  
Your app remains clean and simple.

---

## Installation

### Swift Package Manager

Add KVProxy to your project via Xcode:

1. **File → Add Package Dependencies…**
2. Enter the repository URL: `https://github.com/kvproxy/kvproxy-ios`
3. Choose the version you want.
4. Add the **KVProxy** library to your app target.

**Requirements:** iOS 16.0+

---

## Quick Start

### 1. Initialize KVProxy

Call `KVProxyInitialize` once at app launch.

```swift
import KVProxy

func application(
 _ application: UIApplication,
 didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
) -> Bool {
  // The only line of code you need to add!
  KVProxyInitialize(projectId: "<YOUR_PROJECT_ID>")
  return true
}
```

That’s it.

From this point forward, your configured requests will automatically route through [KVProxy](https://kvproxy.com).

---

### 2. (Optional) Set a Custom Identifier

If you’d like to associate requests with a specific user or session, you can provide a custom identifier:

```swift
KVProxySetCustomId("user_12345")
```

This can be helpful for usage analytics, rate limiting, or debugging.

---

## Dashboard

Configure your proxy rules, store encrypted API keys, define rate limits, and monitor usage from the KVProxy dashboard:

👉 **[https://dash.kvproxy.com](https://dash.kvproxy.com)**

Create a project, add your API keys, define which requests should be proxied, and you’re live.

---

## When Should You Use KVProxy?

KVProxy is a great fit if:

- You’re building an AI-powered mobile app
- You call third-party APIs directly from iOS
- You don’t want to manage backend infrastructure
- You want to ship faster without compromising security

---

## Security

API keys stored in KVProxy are encrypted at rest and never sent to the client.
Clients are validated with DeviceCheck, and requests are forwarded securely through the KVProxy platform.

---

## Learn More

Check out our **[iOS Demo project](https://github.com/KVProxy/kvproxy-ios-demo)** to see how to integrate KVProxy with a **single line of code.**

Visit **[dash.kvproxy.com](https://dash.kvproxy.com)** to create your first project and start protecting your API keys today.

Ship confidently.
Keep secrets secret.

Learn more at **[kvproxy.com](https://kvproxy.com)**
