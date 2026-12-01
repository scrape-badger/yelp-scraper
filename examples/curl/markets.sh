#!/usr/bin/env bash
# List markets with the ScrapeBadger Yelp Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/markets.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/yelp/markets

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/yelp/markets" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
