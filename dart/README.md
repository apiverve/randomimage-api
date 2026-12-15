# Random Image API - Dart/Flutter Client

Random Image returns a random photo from a curated set of about 275 public-domain and CC0 photos in five categories: nature, city, animals, food and abstract. Each result is a download link to our own copy with its width and height, in a small (500px) or medium (1280px) size. Paid plans add custom sizes up to 1920px and up to 5 images per call.

[![pub package](https://img.shields.io/pub/v/apiverve_randomimage.svg)](https://pub.dev/packages/apiverve_randomimage)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Random Image API](https://apiverve.com/marketplace/randomimage?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_randomimage: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_randomimage/apiverve_randomimage.dart';

void main() async {
  final client = RandomimageClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'category': 'nature',
      'size': 'medium',
      'width': 800,
      'height': 600,
      'count': 1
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
    "category": "nature",
    "count": 1,
    "images": [
      {
        "id": "7adc6dcc35ca",
        "category": "nature",
        "title": "Rocks El Torcal de Antequera karst Andalusia Spain",
        "license": "CC0",
        "url": "https://storage.googleapis.com/apiverve/APIResources/randomimage/7adc6dcc35ca/medium.jpg?X-Goog-Algorithm=GOOG4-RSA-SHA256&X-Goog-Expires=172800&X-Goog-Signature=...",
        "width": 1280,
        "height": 852,
        "format": "jpg"
      }
    ],
    "expiresAt": "2026-12-09T22:18:15.178Z"
  }
}
```

## API Reference

- **API Home:** [Random Image API](https://apiverve.com/marketplace/randomimage?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/randomimage](https://docs.apiverve.com/ref/randomimage?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
