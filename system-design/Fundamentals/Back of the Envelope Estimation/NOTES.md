### Back-of-the-envelope: QPS, storage, bandwidth, cache ###

**QPS (queries per second)**
`avg qps = daily req / 86,400`
`peak qps = avg qps * peak factor (usually 2x-5x)`
> if read/write ratio differ we need to split between read qps and write qps. 

**Storage**
`daily storage = writes per day * avg record size`
`total storage = daily storage * retention days * overhead factor`

**Bandwidth**
`ingres (bytes/s) = write qps * avg request size`
`engress (bytes/s) = read qps * avg response size`

**Cache Size**
`Cache Memory = Hot items * avg item size * overhead factor`
> modeled with 80/20 rule, caching the hottest 20% of data or ~20% of daily reads, plus metadata/eviction headroom.

### Example ###
A social feed app with 1,000,000 DAU, where each user makes 10 reads and 1 write per day (10M reads/day, 1M writes/day), a 3x peak factor, 1 KB write size, 5 KB read response, 1-year (~365 days) retention, and 2x replication/overhead:

qps:
avg writes qps = 1M / 86,400    = ~12 qps  (peak = ~36 qps)
avg read qps   = 10M / 86,400   = ~116 qps (peak = ~350 qps)

storage:
daily writes   = 1M * 1 KB      = 1 GB/day
1 year raw     = 1 GB * 365     = 365 GB
with 2x replitcation            = 730 GB

Bandwidth (at Peak): 
Peak Ingress   = 36 qps × 1 KB  = 36 KB/s (~0.29 Mbps)
Peak Egress    = 350 qps × 5 KB = 1.75 MB/s (~14 Mbps)

Cache Size:
Let's say 20% of daily written posts (200,000 posts × 1 KB = 200 MB) are hot, plus 1.5x overhead = ~300 MB.