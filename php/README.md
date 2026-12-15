# Random Image API - PHP Package

Random Image returns a random photo from a curated set of about 275 public-domain and CC0 photos in five categories: nature, city, animals, food and abstract. Each result is a download link to our own copy with its width and height, in a small (500px) or medium (1280px) size. Paid plans add custom sizes up to 1920px and up to 5 images per call.

## Installation

Install via Composer:

```bash
composer require apiverve/randomimage
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Randomimage\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'category' => 'nature',
    'size' => 'medium',
    'width' => 800,
    'height' => 600,
    'count' => 1
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Randomimage\Client;
use APIVerve\Randomimage\Exceptions\APIException;
use APIVerve\Randomimage\Exceptions\ValidationException;

try {
    $response = $client->execute(['category' => 'nature', 'size' => 'medium', 'width' => 800, 'height' => 600, 'count' => 1]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/randomimage?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/randomimage?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/randomimage?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
