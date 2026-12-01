#!/usr/bin/env bash
# Search Yelp Canada with the ScrapeBadger Yelp Scraper API.
# The same endpoint on yelp.ca, with `market=ca`.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-canada.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/yelp/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/yelp/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Toronto, ON' \
  --data-urlencode 'query=sushi' \
  --data-urlencode 'market=ca'
