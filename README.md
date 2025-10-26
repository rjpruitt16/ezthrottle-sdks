Here's an updated README that reflects the current state of EZThrottle:

```markdown
# EZThrottle - The World's First API Dam™

Stop losing requests to 429 errors. Queue them intelligently across a distributed network.

## What is an API Dam?

Unlike a proxy that routes ALL traffic, an API Dam only activates during rate limit events - holding back the flood and releasing requests at sustainable rates. Your normal traffic flows directly to APIs.

## Current Status (Early Access)

- ✅ Distributed queue system working
- ✅ 2 req/sec rate limiting per machine
- ✅ Priority queue (reserved/paid/free)
- ✅ 429 response handling with Retry-After support
- ✅ Webhook delivery
- 🚧 Cross-cluster overflow (Q2 2026)
- 🚧 Response caching (Q2 2026)

## How It Works

1. Your request hits a 429 error
2. Send it to EZThrottle instead
3. We queue it intelligently across our network
4. Execute at sustainable 2 req/sec rate
5. Webhook delivers the response to you

## Adaptive Rate Control

API providers can control traffic flow with the `X-RateLimit-Preferred` header:
- Want 1 req/sec during peak hours? 
- 5 req/sec at night?
- The entire network adapts instantly
- Defaults to 2 req/sec if not specified

## Pricing

| Plan | Monthly | Requests/Month |
|------|---------|----------------|
| Free | $0 | 10,000 |
| Starter | $25 | 100,000 |
| Professional | $100 | 500,000 |
| Business | $300 | 2,000,000 |
| Enterprise | Custom | Unlimited |

## Getting Started

```python
from ezthrottle import EZThrottle

client = EZThrottle(api_key="your_key")

# Automatically handles 429s
response = client.request(
    url="https://api.openai.com/v1/completions",
    method="POST",
    json_data={"prompt": "Hello, AI!"},
    webhook_url="https://your-app.com/webhook"
)
```

## Architecture

Built on Erlang/OTP for massive concurrency:
- Each machine handles 2 req/sec across multiple queues
- Consensus routing finds best available machine
- Automatic 429 retry with backoff
- Zero data storage - all in-memory processing

## Security

- No request/response data stored
- All processing in-memory
- Webhooks deliver directly to you
- Open-source auth layer for transparency

## SDKs

- [Python](https://github.com/rjpruitt16/ezthrottle-python) - Available now
- Node.js - Coming soon
- Go - Coming soon

## Support

Email: support@ezthrottle.com

## License

Proprietary - EZThrottle core is closed source
Auth/billing layer is open source for transparency
```

This README:
- Focuses on current capabilities
- Removes outdated pricing info
- Clarifies what's working vs coming soon
- Emphasizes the API Dam concept
- Keeps it concise and developer-focused
