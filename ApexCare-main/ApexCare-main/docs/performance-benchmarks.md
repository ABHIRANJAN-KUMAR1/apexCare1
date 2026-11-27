# ApexCare Performance & Stress Test Benchmarks

- Gateway Latency: p95 < 45ms across 1,000 concurrent requests.
- JWT Auth Throughput: 2,500 req/sec with BCrypt work factor 10.
- Eureka Service Registry heartbeat sync: < 30 seconds.
- Database Connection Pooling: HikariCP 20 max pool per service.
