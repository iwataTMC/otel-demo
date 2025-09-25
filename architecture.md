```mermaid
---
title: FastAPI OpenTelemetry → Prometheus → Grafana Architecture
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
        traces["Traces<br/>Request spans"]
        
        autoinst --> metrics
        autoinst --> traces
    end

    %% OpenTelemetry Collector
    subgraph collector["🔄 OpenTelemetry Collector"]
        direction TB
        otlp["OTLP Receiver<br/>gRPC: 4317<br/>HTTP: 4318"]
        processor["Processors<br/>• Memory Limiter<br/>• Batch"]
        exporter["Exporters<br/>• Prometheus<br/>• Logging"]
        
        otlp --> processor
        processor --> exporter
    end

    %% Monitoring Stack
    subgraph monitoring["📈 Monitoring Stack"]
        direction LR
        prometheus[("🔍 Prometheus<br/>Metrics Storage<br/>:9090")]
        grafana["📊 Grafana<br/>Visualization<br/>:3000"]
        
        prometheus --> grafana
    end

    %% Data Flow Connections
    fastapi -.->|"Zero Code<br/>Instrumentation"| otel
    otel -->|"Metrics<br/>& Traces"| collector
    collector -->|"Prometheus<br/>Format"| prometheus
    
    %% Direct metrics path (alternative)
    otel -.->|"Direct Metrics<br/>:9464"| prometheus
    
    %% User interactions
    user["👤 User"]
    dashboard["📈 Dashboard"]
    
    user -->|"HTTP Requests"| fastapi
    grafana --> dashboard
    
    %% Styling
    classDef fastapi fill:#e1f5fe,stroke:#0288d1,stroke-width:2px
    classDef otel fill:#f3e5f5,stroke:#7b1fa2,stroke-width:2px
    classDef monitoring fill:#e8f5e8,stroke:#388e3c,stroke-width:2px
    classDef collector fill:#fff3e0,stroke:#f57c00,stroke-width:2px
    classDef user fill:#ffebee,stroke:#d32f2f,stroke-width:2px
    
    class fastapi fastapi
    class otel otel
    class monitoring monitoring
    class collector collector
    class user,dashboard user
```