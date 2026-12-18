<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Worten Scraper API by Piloterr – scrape Worten data as JSON" width="100%"></a>
</p>

# Worten Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Worten Scraper API** lets you extract public data from Worten as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Worten Product API** — Worten Portugal product API: one product from its URL, with price, struck price, printed discount, brand, stock status, GTIN, specs and variants.
- **Worten Search API** — Search Worten Portugal products by keyword or search URL.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Worten Product API](#worten-product-api) | `/v2/worten/product` | 200 | Worten Portugal product API |
| [Worten Search API](#worten-search-api) | `/v2/worten/search` | 200 | Search Worten Portugal products by keyword or search URL. Returns the current price, the struck price, the discount shown on the card and pagination. |

## Table of contents

- [How it works](#how-it-works)
- [Worten Product API](#worten-product-api)
- [Worten Search API](#worten-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Worten Product API

Worten Portugal product API: one product from its URL, with price, struck price, printed discount, brand, stock status, GTIN, specs and variants.

`GET | POST https://api.piloterr.com/v2/worten/product` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product URL from search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/worten/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.worten.pt/produtos/protetor-solar-rosto-antimanchas-com-cor-solare-mrkean-5600954015041",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type WortenProduct = {
  id?: string;
  url?: string;
  gtin?: string;
  brand?: string;
  price?: number;
  title?: string;
  rating?: number;
  seller?: string;
  category?: string;
  currency?: string;
  variants?: unknown[];
  thumbnail?: string;
  availability?: string;
  review_count?: number;
  original_price?: number;
  specifications?: unknown[];
  discount_percent?: number;
};

const params = new URLSearchParams({
  "query": "https://www.worten.pt/produtos/protetor-solar-rosto-antimanchas-com-cor-solare-mrkean-5600954015041",
});

const response = await fetch(`https://api.piloterr.com/v2/worten/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as WortenProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/worten/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.worten.pt/produtos/protetor-solar-rosto-antimanchas-com-cor-solare-mrkean-5600954015041"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "MRKEAN-5600954015041",
  "url": "https://www.worten.pt/produtos/protetor-solar-rosto-antimanchas-com-cor-solare-mrkean-5600954015041",
  "gtin": "5600954015041",
  "brand": "SOLARE",
  "price": 9.74,
  "title": "Protetor Solar Rosto Antimanchas com Cor SOLARE",
  "rating": 4,
  "seller": "example",
  "category": "Protetores Solares Rosto",
  "currency": "EUR",
  "variants": [],
  "thumbnail": "https://www.worten.pt/i/a06bc98436a22f9ec2aadbe9696612b8fdb4a709",
  "availability": "in_stock",
  "review_count": 1,
  "original_price": 14.99,
  "specifications": [],
  "discount_percent": 35
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `gtin` | string |  |
| `brand` | string |  |
| `price` | number |  |
| `title` | string |  |
| `rating` | integer |  |
| `seller` | string |  |
| `category` | string |  |
| `currency` | string |  |
| `variants` | any[] |  |
| `thumbnail` | string |  |
| `availability` | string |  |
| `review_count` | integer |  |
| `original_price` | number |  |
| `specifications` | any[] |  |
| `discount_percent` | integer |  |

## Worten Search API

Search Worten Portugal products by keyword or search URL. Returns the current price, the struck price, the discount shown on the card and pagination.

`GET | POST https://api.piloterr.com/v2/worten/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword or a full worten.pt search URL. |
| `page` | number | — | Page from 1. Page 2 is sent as page=2. |
| `country` | string | — | pt. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/worten/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "protetor solar rosto",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type WortenSearch = {
  results?: {
    id?: string;
    url?: string;
    brand?: unknown;
    price?: number;
    title?: string;
    rating?: number;
    seller?: string;
    category?: unknown;
    currency?: string;
    thumbnail?: string;
    availability?: unknown;
    review_count?: number;
    original_price?: number;
    discount_percent?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "protetor solar rosto",
});

const response = await fetch(`https://api.piloterr.com/v2/worten/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as WortenSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/worten/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "protetor solar rosto"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "MRKEAN-5600954015041",
      "url": "https://www.worten.pt/produtos/protetor-solar-rosto-antimanchas-com-cor-solare-mrkean-5600954015041",
      "brand": null,
      "price": 9.74,
      "title": "Protetor Solar Rosto Antimanchas com Cor SOLARE",
      "rating": 4,
      "seller": "example",
      "category": null,
      "currency": "EUR",
      "thumbnail": "https://www.worten.pt/i/51b755c214a87c2bd9f3e762dcb3de51e26ef4b6",
      "availability": null,
      "review_count": 1,
      "original_price": 14.99,
      "discount_percent": 35
    }
  ],
  "pagination": {
    "next": "https://www.worten.pt/search?query=protetor+solar+rosto&page=2",
    "page": 1,
    "per_page": 48,
    "total_pages": 21,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].brand` | null |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].rating` | integer |  |
| `results[].seller` | string |  |
| `results[].category` | null |  |
| `results[].currency` | string |  |
| `results[].thumbnail` | string |  |
| `results[].availability` | null |  |
| `results[].review_count` | integer |  |
| `results[].original_price` | number |  |
| `results[].discount_percent` | integer |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Worten plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Worten?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/worten/product` **200**, `/v2/worten/search` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Worten API return?

Each endpoint returns structured JSON: **Worten Product** — `id`, `url`, `gtin`, `brand`, `price`, `title`; **Worten Search** — `results[]`, `results[].id`, `results[].url`, `results[].brand`, `results[].price`, `results[].title`.

### How do I paginate Worten results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `country` — see the parameter tables above for accepted values.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Worten is a trademark of its respective owner. This repository is not affiliated with or endorsed by Worten. Examples are released under the MIT license.</sub>
