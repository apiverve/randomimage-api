# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_randomimage"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Random Image API - Ruby Client"
  spec.description   = "Random Image returns a random photo from a curated set of about 275 public-domain and CC0 photos in five categories: nature, city, animals, food and abstract. Each result is a download link to our own copy with its width and height, in a small (500px) or medium (1280px) size. Paid plans add custom sizes up to 1920px and up to 5 images per call."
  spec.homepage      = "https://apiverve.com/marketplace/randomimage?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/randomimage-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/randomimage"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
