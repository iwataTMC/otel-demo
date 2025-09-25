```mermaid
---
title: FastAPI + OpenTelemetry + Prometheus + Grafana + Jaeger Architecture
---
flowchart TD
    %% FastAPI Application Layer
    subgraph fastapi["🚀 FastAPI Application"]
        direction TB
        app["main.py<br/>FastAPI App"]
        endpoints["API Endpoints<br/>/ , /items/{id}"]
        app --> endpoints
    end

    %% OpenTelemetry Instrumentation Layer
    subgraph otel["📊 OpenTelemetry Layer"]
        direction TB
        autoinst["Auto Instrumentation<br/>opentelemetry-instrument"]
        metrics["Metrics Collection<br/>• HTTP requests<br/>• Response times<br/>• Error rates"]
        traces["Traces Collection<br/>• Request spans<br/>• Service topology<br/>• Call chains"]
        
        autoinst --> metrics
        autoinst --> traces
    end

    %% OpenTelemetry Collector
    subgraph collector["🔄 OpenTelemetry Collector"]
        direction TB
        otlp["OTLP Receiver<br/>gRPC: 4317<br/>HTTP: 4318"]
        processor["Processors<br/>• Memory Limiter<br/>• Batch<br/>• Sampling"]
        exporters["Exporters<br/>• Prometheus (Metrics)<br/>• Jaeger (Traces)<br/>• Logging"]
        
        otlp --> processor
        processor --> exporters
    end

    %% Monitoring Stack - Metrics
    subgraph monitoring["📈 Metrics Stack"]
        direction TB
        prometheus[("🔍 Prometheus<br/>Metrics Storage<br/>:9090")]
        grafana["📊 Grafana<br/>Metrics Visualization<br/>:3000"]
        
        prometheus --> grafana
    end

    %% Tracing Stack - Jaeger
    subgraph tracing["🔍 Tracing Stack"]
        direction TB
        jaeger[("🕵️ Jaeger<br/>Distributed Tracing<br/>:16686")]
        jaegerquery["Jaeger Query UI<br/>• Trace Search<br/>• Service Map<br/>• Dependencies"]
        
        jaeger --> jaegerquery
    end

    %% Data Flow Connections
    fastapi -.->|"Zero Code<br/>Instrumentation"| otel
    
    %% Metrics flow
    otel -->|"Metrics<br/>OTLP"| collector
    collector -->|"Prometheus<br/>Format"| prometheus
    
    %% Traces flow
    otel -->|"Traces<br/>OTLP"| collector
    collector -->|"Jaeger<br/>Format"| jaeger
    
    %% Direct metrics path (alternative)
    otel -.->|"Direct Metrics<br/>:9464"| prometheus
    
    %% User interactions
    user["👤 User"]
    metricsdash["📈 Metrics Dashboard"]
    tracesdash["🔍 Traces Dashboard"]
    
    user -->|"HTTP Requests"| fastapi
    grafana --> metricsdash
    jaegerquery --> tracesdash
    
    %% Cross-correlation
    grafana -.->|"Trace Links"| jaeger
    jaeger -.->|"Metrics Links"| grafana
    
    %% Styling
    classDef fastapi fill:#e1f5fe,stroke:#0288d1,stroke-width:2px
    classDef otel fill:#f3e5f5,stroke:#7b1fa2,stroke-width:2px
    classDef monitoring fill:#e8f5e8,stroke:#388e3c,stroke-width:2px
    classDef tracing fill:#fff8e1,stroke:#f57f17,stroke-width:2px
    classDef collector fill:#fff3e0,stroke:#f57c00,stroke-width:2px
    classDef user fill:#ffebee,stroke:#d32f2f,stroke-width:2px
    
    class fastapi fastapi
    class otel otel
    class monitoring monitoring
    class tracing tracing
    class collector collector
    class user,metricsdash,tracesdash user
```