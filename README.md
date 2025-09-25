# FastAPI OpenTelemetry Demo

このプロジェクトは、FastAPIアプリケーションにOpenTelemetryを使用したゼロコード計装を実装し、Prometheus/Grafanaで可視化するデモです。

## 構成

- **FastAPI App**: Python 3.13でビルドされたFastAPIアプリケーション
- **OpenTelemetry**: 自動計装によるメトリクス収集
- **OpenTelemetry Collector**: メトリクスとトレースの収集・エクスポート
- **Prometheus**: メトリクスストレージ
- **Grafana**: 可視化ダッシュボード

## 起動方法

```bash
# Docker Composeでサービスを起動
docker-compose up --build

# または、バックグラウンドで起動
docker-compose up --build -d
```

## アクセス方法

- **FastAPI App**: http://localhost:8000
  - API Docs: http://localhost:8000/docs
- **Prometheus**: http://localhost:9090
- **Grafana**: http://localhost:3000 (admin/admin)
- **FastAPI Metrics**: http://localhost:9464/metrics
- **OpenTelemetry Collector Metrics**: http://localhost:8889/metrics

## Grafanaログイン後の手順

### 1. ログイン

Grafana（http://localhost:3000）にアクセスし、以下の情報でログインしてください：

- **Username**: `admin`
- **Password**: `admin`

初回ログイン時にパスワードの変更を求められる場合がありますが、デモ環境では「Skip」を選択して構いません。

### 2. データソースの確認

ログイン後、データソースが正しく設定されているか確認します：

1. 左側メニューの **⚙️ Configuration** → **Data sources** をクリック
2. **Prometheus** データソースが表示されていることを確認
3. 「Test」ボタンをクリックして接続を確認（緑色の成功メッセージが表示されればOK）

### 3. ダッシュボードの表示

事前に設定されたダッシュボードを確認します：

1. 左側メニューの **📊 Dashboards** をクリック
2. **FastAPI OpenTelemetry Dashboard** を選択
3. 初期状態では「No data」と表示される場合があります（これは正常です）

### 4. メトリクスの生成とダッシュボードでの確認

ダッシュボードにデータを表示するため、FastAPI アプリケーションにアクセスしてメトリクスを生成します：

```bash
# 複数回リクエストを送信してメトリクスを生成
curl http://localhost:8000/
curl http://localhost:8000/items/42?q=test
curl -X PUT http://localhost:8000/items/42 \
  -H "Content-Type: application/json" \
  -d '{"name": "test item", "price": 100.0, "is_offer": true}'

# 複数回実行してデータを蓄積
for i in {1..10}; do curl http://localhost:8000/; sleep 1; done
```

### 5. ダッシュボードの確認

メトリクス生成後（1-2分後）、Grafanaダッシュボードで以下を確認できます：

- **HTTP Request Rate**: リクエスト数の推移
- **HTTP Response Time**: レスポンス時間の分布（95パーセンタイル、50パーセンタイル）

### 6. 時間範囲の調整

ダッシュボード右上の時間選択で「Last 5 minutes」や「Last 15 minutes」に設定すると、最近のメトリクスが見やすくなります。

### 7. 追加のメトリクス確認

PrometheusのWeb UI（http://localhost:9090）でも生のメトリクスを確認できます：

1. http://localhost:9090 にアクセス
2. 「Graph」タブで以下のクエリを実行：
   - `http_server_requests_total`: HTTPリクエスト総数
   - `http_server_duration_bucket`: レスポンス時間のヒストグラム

## API エンドポイント

- `GET /`: Hello World
- `GET /items/{item_id}`: アイテム情報取得
- `PUT /items/{item_id}`: アイテム更新

## テスト方法

アプリケーションの動作を確認するため、以下のコマンドでAPIをテストしてください：

```bash
# ルートエンドポイント
curl http://localhost:8000/

# アイテム取得
curl http://localhost:8000/items/42?q=test

# アイテム更新
curl -X PUT http://localhost:8000/items/42 \
  -H "Content-Type: application/json" \
  -d '{"name": "test item", "price": 100.0, "is_offer": true}'
```

## メトリクス確認

OpenTelemetryが自動的に収集するメトリクス：

- HTTP リクエスト数
- レスポンス時間
- エラー率
- リクエストサイズ
- レスポンスサイズ

## 停止方法

```bash
docker-compose down

# ボリュームも削除する場合
docker-compose down -v
```

## カスタマイズ

- `otel-collector-config.yaml`: OpenTelemetry Collectorの設定
- `prometheus.yml`: Prometheusの設定
- `grafana/dashboards/fastapi-dashboard.json`: Grafanaダッシュボードの設定


