# EZThrottle SDKs

Official SDKs for [EZThrottle](https://ezthrottle.com) - The World's First API Aqueduct™

Stop losing requests to 429 errors. Queue them intelligently across a distributed network.

## Installation

### Python
```bash
pip install ezthrottle
```

**PyPI:** https://pypi.org/project/ezthrottle/

### Node.js
```bash
npm install ezthrottle
```

**npm:** https://www.npmjs.com/package/ezthrottle

### Go
```bash
go get github.com/rjpruitt16/ezthrottle-sdk/go
```

**GitHub:** https://github.com/rjpruitt16/ezthrottle-sdk

---

## Quick Start

### Python

```python
from ezthrottle import EZThrottle

client = EZThrottle(api_key="your_key")

# Queue a request
response = client.queue_request(
    url="https://api.example.com/data",
    webhook_url="https://your-webhook.com"
)

print(f"Job queued: {response['job_id']}")
```

**Handle rate limits:**
```python
from ezthrottle import EZThrottle, EZThrottleError
import time

client = EZThrottle(api_key="your_key")

try:
    response = client.queue_request(
        url="https://api.example.com/data",
        webhook_url="https://your-webhook.com"
    )
except EZThrottleError as e:
    if e.retry_at:
        wait_ms = e.retry_at - int(time.time() * 1000)
        print(f"Rate limited, retry in {wait_ms}ms")
        
        # Retry with suggested timestamp
        time.sleep(wait_ms / 1000)
        response = client.queue_request(
            url="https://api.example.com/data",
            webhook_url="https://your-webhook.com",
            retry_at=e.retry_at
        )
```

### Node.js

```javascript
const { EZThrottle } = require('ezthrottle');

const client = new EZThrottle('your_key');

// Queue a request
const response = await client.queueRequest({
  url: 'https://api.example.com/data',
  webhookUrl: 'https://your-webhook.com'
});

console.log(`Job queued: ${response.jobId}`);
```

**Handle rate limits:**
```javascript
const { EZThrottle, EZThrottleError } = require('ezthrottle');

const client = new EZThrottle('your_key');

try {
  const response = await client.queueRequest({
    url: 'https://api.example.com/data',
    webhookUrl: 'https://your-webhook.com'
  });
} catch (error) {
  if (error instanceof EZThrottleError && error.retryAt) {
    const waitMs = error.retryAt - Date.now();
    console.log(`Rate limited, retry in ${waitMs}ms`);
    
    // Retry with suggested timestamp
    await new Promise(resolve => setTimeout(resolve, waitMs));
    const response = await client.queueRequest({
      url: 'https://api.example.com/data',
      webhookUrl: 'https://your-webhook.com',
      retryAt: error.retryAt
    });
  }
}
```

### Go

```go
package main

import (
    "fmt"
    "log"
    "time"
    
    "github.com/rjpruitt16/ezthrottle-sdk/go"
)

func main() {
    client := ezthrottle.NewClient("your_key")
    
    // Queue a request
    req := &ezthrottle.QueueRequest{
        URL:        "https://api.example.com/data",
        WebhookURL: "https://your-webhook.com",
        Method:     "GET",
    }
    
    resp, err := client.QueueRequest(req)
    if err != nil {
        log.Fatal(err)
    }
    
    fmt.Printf("Job queued: %s\n", resp.JobID)
}
```

**Handle rate limits:**
```go
resp, err := client.QueueRequest(req)
if err != nil {
    if ezErr, ok := err.(*ezthrottle.EZThrottleError); ok && ezErr.RetryAt > 0 {
        waitMs := ezErr.RetryAt - time.Now().UnixMilli()
        fmt.Printf("Rate limited, retry in %dms\n", waitMs)
        
        // Wait and retry with suggested timestamp
        time.Sleep(time.Duration(waitMs) * time.Millisecond)
        req.RetryAt = ezErr.RetryAt
        resp, err = client.QueueRequest(req)
    }
}
```

---

## What is EZThrottle?

Unlike a proxy that routes ALL traffic, an API Aqueduct only activates during rate limit events - holding back the flood and releasing requests at sustainable rates. Your normal traffic flows directly to APIs.

### How It Works

1. Your request hits a 429 error
2. Send it to EZThrottle instead
3. We queue it intelligently across our network
4. Execute at sustainable rates
5. Webhook delivers the response to you

### Current Status (v1.0)

- ✅ Distributed queue system
- ✅ Rate limiting per machine
- ✅ Priority queue (reserved/paid/free)
- ✅ 429 response handling with Retry-After support
- ✅ Webhook delivery
- 🚧 Cross-cluster overflow (Q2 2026)
- 🚧 Response caching (Q2 2026)

---

## Documentation

- [Python SDK](./python/) - Full API reference
- [Node.js SDK](./node/) - Full API reference
- [Go SDK](./go/) - Full API reference

---

## Pricing

| Plan | Monthly | Requests/Month |
|------|---------|----------------|
| Free | $0 | 10,000 |
| Starter | $25 | 100,000 |
| Professional | $100 | 500,000 |
| Business | $300 | 2,000,000 |
| Enterprise | Custom | Unlimited |

---

## Support

- **Email:** support@ezthrottle.com
- **Documentation:** https://docs.ezthrottle.com
- **Website:** https://ezthrottle.com

---

## Contributing

See individual SDK directories for contribution guidelines:
- [Python Contributing](./python/CONTRIBUTING.md)
- [Node.js Contributing](./node/CONTRIBUTING.md)
- [Go Contributing](./go/CONTRIBUTING.md)

---

## License

MIT - See [LICENSE](./LICENSE) file for details.

---

## Architecture

Built on Erlang/OTP for massive concurrency:
- Each machine handles requests across multiple queues
- Consensus routing finds best available machine
- Automatic 429 retry with backoff
- Zero data storage - all in-memory processing

## Security

- No request/response data stored
- All processing in-memory
- Webhooks deliver directly to you
- Open-source auth layer for transparency
