# Random Image API - Ruby Gem

Random Image returns a random photo from a curated set of about 275 public-domain and CC0 photos in five categories: nature, city, animals, food and abstract. Each result is a download link to our own copy with its width and height, in a small (500px) or medium (1280px) size. Paid plans add custom sizes up to 1920px and up to 5 images per call.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_randomimage'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_randomimage
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_randomimage'

# Initialize the client
client = APIVerve::Randomimage::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  category: "nature",
  size: "medium",
  width: 800,
  height: 600,
  count: 1
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ category: "nature", size: "medium", width: 800, height: 600, count: 1 })
  puts response["data"]
rescue APIVerve::Randomimage::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Randomimage::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Randomimage::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/randomimage?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/randomimage?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/randomimage?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
