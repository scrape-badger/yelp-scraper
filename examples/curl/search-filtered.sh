#!/usr/bin/env bash
# Search a category, sorted by rating with the ScrapeBadger Yelp Scraper API.
# The same endpoint with a Yelp category instead of free text, sorted by rating.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-filtered.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/yelp/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/yelp/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Chicago, IL' \
  --data-urlencode 'category=coffee' \
  --data-urlencode 'sort_by=rating'
