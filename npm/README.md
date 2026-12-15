# Random Image API

Random Image returns a random photo from a curated set of about 275 public-domain and CC0 photos in five categories: nature, city, animals, food and abstract. Each result is a download link to our own copy with its width and height, in a small (500px) or medium (1280px) size. Paid plans add custom sizes up to 1920px and up to 5 images per call.

[![npm version](https://img.shields.io/npm/v/@apiverve/randomimage.svg)](https://www.npmjs.com/package/@apiverve/randomimage)

This is a JavaScript wrapper for the [Random Image API](https://apiverve.com/marketplace/randomimage?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/randomimage
```

Using yarn:
```shell
yarn add @apiverve/randomimage
```

---

## Configuration

Before using the Random Image API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Random Image API documentation is found here: [https://docs.apiverve.com/ref/randomimage](https://docs.apiverve.com/ref/randomimage?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const randomimageAPI = require('@apiverve/randomimage');
const api = new randomimageAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  category: "nature",
  size: "medium",
  width: 800,
  height: 600,
  count: 1
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  category: "nature",
  size: "medium",
  width: 800,
  height: 600,
  count: 1
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  category: "nature",
  size: "medium",
  width: 800,
  height: 600,
  count: 1
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
