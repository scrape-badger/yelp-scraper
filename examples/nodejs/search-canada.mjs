// Search Yelp Canada with the ScrapeBadger Yelp Scraper API.
//
// The same endpoint on yelp.ca, with `market=ca`.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-canada.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/yelp/search

const params = new URLSearchParams({
  location: 'Toronto, ON',
  query: 'sushi',
  market: 'ca',
});

const response = await fetch(`https://scrapebadger.com/v1/yelp/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
