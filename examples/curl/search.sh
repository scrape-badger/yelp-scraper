#!/usr/bin/env bash
# Search businesses with the ScrapeBadger Yelp Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/yelp/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/yelp/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=San Francisco, CA' \
  --data-urlencode 'query=pizza'
