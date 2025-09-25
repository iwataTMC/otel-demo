# FastAPI OpenTelemetry Demo with Jaeger

## Jaegerを含むアーキテクチャ

Jaegerを追加すると、OpenTelemetryエコシステムに**分散トレーシング**機能が加わります：

### 🔍 **Jaegerの役割**
- **分散トレーシング**: リクエストが複数のサービス間を通る際の詳細な追跡
- **サービス依存関係の可視化**: マイクロサービス間の関係性をマップ表示
- **パフォーマンス分析**: ボトルネックとなるサービスやオペレーションの特定
- **エラートレーシング**: エラーが発生した箇所と原因の詳細な追跡

## 起動方法（Jaeger付き）

```bash
# Jaeger対応のDocker Compose設定で起動
docker-compose -f docker-compose-jaeger.yml up --build

# または、バックグラウンドで起動
docker-compose -f docker-compose-jaeger.yml up --build -d
```

## アクセスポイント

### 既存のサービス
- **FastAPI App**: http://localhost:8000
- **Prometheus**: http://localhost:9090
- **Grafana**: http://localhost:3000 (admin/admin)

### 新規追加：Jaeger
- **Jaeger UI**: http://localhost:16686
  - トレースの検索・表示
  - サービスマップの表示
  - 依存関係の分析

## Jaegerで確認できること

### 1. **リクエストトレース**
- 単一リクエストの完全な実行経路
- 各オペレーションの実行時間
- エラー発生箇所の特定

### 2. **サービスマップ**
- サービス間の依存関係を視覚化
- 呼び出し頻度と成功率
- レスポンス時間の分布

### 3. **パフォーマンス分析**
- 最も時間のかかるオペレーション
- ボトルネックの特定
- エラー率の高いサービス

## データフロー（Jaeger追加後）

```
👤 User Request
    ↓
🚀 FastAPI App (ゼロコード計装)
    ↓
📊 OpenTelemetry (メトリクス + トレース)
    ↓
🔄 OpenTelemetry Collector
    ├── 📈 Prometheus → Grafana (メトリクス)
    └── 🕵️ Jaeger (トレース)
```

## メトリクス vs トレース

### 📈 **メトリクス（Prometheus/Grafana）**
- **What**: 何が起きたか（リクエスト数、レスポンス時間、エラー率）
- **When**: いつ起きたか（時系列データ）
- **用途**: アラート、容量計画、SLA監視

### 🔍 **トレース（Jaeger）**
- **How**: どのように起きたか（リクエストの詳細な実行経路）
- **Why**: なぜ遅いのか（ボトルネックの詳細分析）
- **用途**: デバッグ、パフォーマンス最適化、障害分析

## 実際の使用シナリオ

### シナリオ1: パフォーマンス問題の調査
1. **Grafana**でレスポンス時間の異常を検知
2. **Jaeger**で該当時間のトレースを検索
3. 遅いオペレーションを特定し、改善

### シナリオ2: エラーの根本原因分析
1. **Prometheus**でエラー率の上昇を検知
2. **Jaeger**でエラーが発生したトレースを検索
3. エラーの発生箇所と原因を詳細に分析

## 停止方法

```bash
docker-compose -f docker-compose-jaeger.yml down

# ボリュームも削除する場合
docker-compose -f docker-compose-jaeger.yml down -v
```

## 設定ファイル

- `docker-compose-jaeger.yml`: Jaeger対応のDocker Compose設定
- `otel-collector-config-jaeger.yaml`: トレースエクスポート対応のCollector設定