# Tor Node Detector API - Dart/Flutter Client

Tor Node Detector is a Tor exit node checker API: send any IP address and it tells you whether that IP belongs to an active Tor exit node, so you can identify traffic originating from the anonymity network.

[![pub package](https://img.shields.io/pub/v/apiverve_tordetect.svg)](https://pub.dev/packages/apiverve_tordetect)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Tor Node Detector API](https://apiverve.com/marketplace/tordetect?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_tordetect: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_tordetect/apiverve_tordetect.dart';

void main() async {
  final client = TordetectClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'ip': '171.25.193.234'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "ipAddress": "204.8.96.141",
    "isTor": true,
    "ipDetails": {
      "country": "US",
      "region": null,
      "timezone": "America/Chicago"
    },
    "parsed": true,
    "asn": "AS62744",
    "asnName": "QUINTEX",
    "isTorRelay": true,
    "relay": {
      "nickname": "Quintex152",
      "isExit": true,
      "flags": [
        "Exit",
        "Fast",
        "Guard",
        "HSDir",
        "Running",
        "Stable",
        "V2Dir",
        "Valid"
      ],
      "firstSeen": "2026-07-03T01:00:00Z",
      "lastSeen": "2026-10-27T01:00:00Z"
    }
  }
}
```

## API Reference

- **API Home:** [Tor Node Detector API](https://apiverve.com/marketplace/tordetect?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/tordetect](https://docs.apiverve.com/ref/tordetect?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
