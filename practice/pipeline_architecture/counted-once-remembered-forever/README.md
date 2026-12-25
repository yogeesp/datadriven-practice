# Counted Once, Remembered Forever

*Nobody trades stocks without two witnesses*

[Pipeline Architecture · Easy · on DataDriven](https://datadriven.io/problems/counted_once_remembered_forever)

## How it went

| | |
|---|---|
| Solved | 2026-12-12 |
| Accepted | on the 2nd submission |
| Hints | none |
| Concepts | API Ingestion, Batch Processing, Data Quality & Validation, Deduplication Strategies, Event-Driven Architecture, Event Streaming Platforms, Full vs Incremental Load, Idempotency, Lambda Architecture, Late-Arriving Data, Pipeline Monitoring, Partitioning Strategies, Retry & Failure Handling, Stream Processing |

## The design

```mermaid
flowchart LR
    n1[("<b>Source</b><br/>source")]
    n2("<b>Consumer</b><br/>Intraday account")
    n3("<b>Consumer</b><br/>Regulatory filing")
    n4["<b>Transform</b><br/>transform"]
    n1 --> n4
    n4 --> n2
    n4 --> n3
    classDef source fill:#1B3D2E,stroke:#34D399,color:#34D399
    classDef transform fill:#1E3A5F,stroke:#5B8DEF,color:#5B8DEF
    classDef consumer fill:#1E3A5F,stroke:#94A3B8,color:#94A3B8
    class n1 source
    class n4 transform
    class n2,n3 consumer
    linkStyle 0 stroke:#3B82F6
    linkStyle 1 stroke:#3B82F6
    linkStyle 2 stroke:#3B82F6
```

The whole design, with every component's settings, the connections, the zones and where each sits on the canvas, is in [`architecture.json`](./architecture.json).
