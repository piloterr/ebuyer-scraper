<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ebuyer-scraper"><img src="images/banner.png" alt="Ebuyer Scraper API by Piloterr – scrape Ebuyer data as JSON" width="100%"></a>
</p>

# Ebuyer Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ebuyer-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Ebuyer Scraper API** lets you extract public data from Ebuyer as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Ebuyer Product API** — Get one Ebuyer product by URL: GBP price, reference price, stock status, brand, colour, images and full description.
- **Ebuyer Search API** — Search Ebuyer, a UK computer and electronics retailer, by keyword or URL and get product names, brands and GBP prices for price tracking.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Ebuyer Product API](#ebuyer-product-api) | `/v2/ebuyer/product` | 100 | Get one Ebuyer product by URL |
| [Ebuyer Search API](#ebuyer-search-api) | `/v2/ebuyer/search` | 100 | Search Ebuyer, a UK computer and electronics retailer, by keyword or URL and get product names, brands and GBP prices for price tracking. |

## Table of contents

- [How it works](#how-it-works)
- [Ebuyer Product API](#ebuyer-product-api)
- [Ebuyer Search API](#ebuyer-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ebuyer-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Ebuyer Product API

Get one Ebuyer product by URL: GBP price, reference price, stock status, brand, colour, images and full description.

`GET | POST https://api.piloterr.com/v2/ebuyer/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Ebuyer product page URL, ending in a dash and a number. Write a slash inside the product name as %2F. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/ebuyer/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.ebuyer.com/steelseries-rival-3-gen-2-gaming-mouse-727344",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EbuyerProduct = {
  id?: string;
  url?: string;
  name?: string;
  brand?: string;
  image?: string;
  price?: number;
  colour?: string;
  images?: string[];
  currency?: string;
  in_stock?: boolean;
  description?: string;
  price_display?: string;
  compare_at_price?: number;
  compare_at_price_display?: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.ebuyer.com/steelseries-rival-3-gen-2-gaming-mouse-727344",
});

const response = await fetch(`https://api.piloterr.com/v2/ebuyer/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EbuyerProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/ebuyer/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.ebuyer.com/steelseries-rival-3-gen-2-gaming-mouse-727344"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "72734403",
  "url": "https://www.ebuyer.com/steelseries-rival-3-gen-2-gaming-mouse-727344",
  "name": "SteelSeries Rival 3 Gen 2 Gaming Mouse",
  "brand": "SteelSeries",
  "image": "https://cdn.media.amplience.net/i/frasersdev/72734403_o.jpg?v=20250617103144",
  "price": 34.99,
  "colour": "Black",
  "images": [
    "https://cdn.media.amplience.net/i/frasersdev/72734403_o.jpg?v=20250617103144",
    "https://cdn.media.amplience.net/i/frasersdev/72734403_o.jpg?v=20250617103144&fmt=jpg&upscale=true&w=1400&h=1400&sm=scaleFit&$h-ttl$"
  ],
  "currency": "GBP",
  "in_stock": true,
  "description": "Outshine the Competition Using the same cutting-edge technology as our pro line of gaming products, including brilliant Prism lighting, a…",
  "price_display": "£34.99",
  "compare_at_price": null,
  "compare_at_price_display": null
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ebuyer SKU of the product. |
| `url` | string | Canonical product URL. |
| `name` | string | Product title. |
| `brand` | string | Brand name. |
| `image` | string | Main image URL. |
| `price` | number | Current price. |
| `colour` | string | Selected colour, when the page shows a selector. |
| `images` | string[] | Up to 6 image URLs. |
| `currency` | string | Currency code, GBP. |
| `in_stock` | boolean | Stock status, null when the page does not say. |
| `description` | string | Product description as plain text. |
| `price_display` | string | Current price formatted in pounds. |
| `compare_at_price` | number | Struck reference price, null without one. |
| `compare_at_price_display` | null | Reference price formatted in pounds. |

## Ebuyer Search API

Search Ebuyer, a UK computer and electronics retailer, by keyword or URL and get product names, brands and GBP prices for price tracking.

`GET | POST https://api.piloterr.com/v2/ebuyer/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A search keyword or an https://www.ebuyer.com/search URL with a q argument. |
| `page` | number | — | Result page, a whole number from 1. Default 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/ebuyer/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "rtx 5070",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EbuyerSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    brand?: string;
    image?: string;
    price?: number;
    price_display?: string;
    compare_at_price?: unknown;
    compare_at_price_display?: unknown;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "rtx 5070",
});

const response = await fetch(`https://api.piloterr.com/v2/ebuyer/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EbuyerSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/ebuyer/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "rtx 5070"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "39202703",
      "url": "https://www.ebuyer.com/logitech-mx-master-3-bluetooth-mouse-392027",
      "name": "Logitech MX Master 3 Bluetooth Mouse",
      "brand": "Logitech",
      "image": "https://cdn.media.amplience.net/i/frasersdev/39202703_o?fmt=auto&upscale=false&w=345&h=345&v=1&sm=c&$h-ttl$",
      "price": 89.99,
      "price_display": "£89.99",
      "compare_at_price": null,
      "compare_at_price_display": null
    },
    {
      "id": "37377403",
      "url": "https://www.ebuyer.com/asus-asus-tuf-wired-m3-gen-ii-gaming-mouse-373774",
      "name": "ASUS TUF Wired M3 Gen II Gaming Mouse",
      "brand": "ASUS",
      "image": "https://cdn.media.amplience.net/i/frasersdev/37377403_o?fmt=auto&upscale=false&w=345&h=345&v=1&sm=c&$h-ttl$",
      "price": 29.99,
      "price_display": "£29.99",
      "compare_at_price": 34.99,
      "compare_at_price_display": "£34.99"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 7,
    "total_pages": 1,
    "total_results": 7
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products on the page, each with id, name, url, price, price_display, brand, image, compare_at_price and compare_at_price_display. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].brand` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].price_display` | string |  |
| `results[].compare_at_price` | null |  |
| `results[].compare_at_price_display` | null |  |
| `pagination` | object | Current page, results per page, total results, total pages and next page URL, which can be null. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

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

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Ebuyer plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=ebuyer-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Ebuyer?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/ebuyer/product` **100**, `/v2/ebuyer/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=ebuyer-scraper) for plans.

### What data does the Ebuyer API return?

Each endpoint returns structured JSON: **Ebuyer Product** — `id`, `url`, `name`, `brand`, `image`, `price`; **Ebuyer Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].brand`, `results[].image`.

### How do I paginate Ebuyer results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=ebuyer-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ebuyer-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ebuyer-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ebuyer-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Ebuyer is a trademark of its respective owner. This repository is not affiliated with or endorsed by Ebuyer. Examples are released under the MIT license.</sub>
