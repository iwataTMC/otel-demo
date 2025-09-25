FROM python:3.13-slim

WORKDIR /app

# OpenTelemetry自動計装のための依存関係をインストール
RUN pip install \
    fastapi \
    uvicorn \
    opentelemetry-distro \
    opentelemetry-exporter-prometheus \
    opentelemetry-instrumentation-fastapi \
    opentelemetry-instrumentation-requests \
    opentelemetry-instrumentation-urllib3 \
    opentelemetry-instrumentation-httpx \
    opentelemetry-api \
    opentelemetry-sdk \
    pydantic

# アプリケーションファイルをコピー
COPY main.py .

# OpenTelemetry自動計装を初期化
RUN opentelemetry-bootstrap -a install

# ポート8000を公開
EXPOSE 8000

# 環境変数でOpenTelemetryを設定
ENV OTEL_PYTHON_LOGGING_AUTO_INSTRUMENTATION_ENABLED=true
ENV OTEL_METRIC_EXPORT_INTERVAL=5000
ENV OTEL_EXPORTER_PROMETHEUS_HOST=0.0.0.0
ENV OTEL_EXPORTER_PROMETHEUS_PORT=9464

# OpenTelemetry自動計装でアプリケーションを起動
CMD ["opentelemetry-instrument", "--traces_exporter", "console", "--metrics_exporter", "prometheus", "--service_name", "fastapi-demo", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]