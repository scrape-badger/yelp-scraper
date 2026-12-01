"""Search a category, sorted by rating with the ScrapeBadger Yelp Scraper API.

The same endpoint with a Yelp category instead of free text, sorted by rating.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-filtered.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/yelp/search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/yelp/search",
    headers={"X-API-Key": API_KEY},
    params={
        "location": "Chicago, IL",
        "category": "coffee",
        "sort_by": "rating",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
