# Copilot Instructions
chatでは日本語で回答してください。
コード上のコメントは英語・日本語を併記してください。

# code generation guidelines
コード生成時には、Flutterのベストプラクティスに従い、パフォーマンスと可読性を重視してください。

プロジェクト内のファイルを参照する際には、以下のように、相対パスではなくパッケージインポートを使用してください。
```
import 'package:your_package/your_file.dart';
```

## folder structure
プロジェクトのフォルダ構成は以下のようにしてください。
```
lib/
  controllers/     # ビジネスロジック
  env/             # 環境変数
  extensions/      # 拡張メソッド
  models/          # データモデル
  providers/       # Riverpodのプロバイダー
  repositories/    # データリポジトリ
  routes/          # ルーティング設定
  services/        # サービス層
  screens/         # 画面ウィジェット
  widgets/         # 再利用可能なウィジェット
  services/        # データベースやストレージのサービス
  utils/           # ユーティリティ関数
  widgets/         # 再利用可能なウィジェット
  main.dart        # エントリーポイント
test/
  unit/            # ユニットテスト
    <subfolders for different modules>/
  widget/          # ウィジェットテスト
    <subfolders for different screens>/
```

# project instructions
このリポジトリはFlutter+Driftを使用したweb及びモバイルアプリケーションでのローカルデータベースのサンプルプロジェクトです。
Flutterを使用して画像のアップロード、表示、管理を行う機能を実装してください。

## project name
プロジェクトのパッケージ名は「drift_test」とし、表示名は「Flutter Local Data Sample」としてください。

## data management
データ管理は、すべてローカルで完結するようにしてください。
ネットワーク接続が無い場合でもアプリが正常に動作するように設計してください。

## local database
ローカルデータベースにはDriftを使用してください。Driftは、Flutterアプリケーションでのローカルデータベース管理に適しています。

## local image storage
画像は、モバイルアプリの場合はローカルストレージ。webアプリの場合はDriftに保存してください。
画像のメタデータはモバイル/WebともにDriftに保存してください。

## libraries
以下のライブラリを使用してください。
ライブラリ追加時にはpubspec.yamlを直接変更せずに、以下のコマンドを使用して追加してください。
```
dart pub add <library_name>
```

### phase 1
- `drift`: ローカルデータベースの管理に使用します。
- `envied`: 環境変数の管理に使用します。
- `flutter_riverpod`: 状態管理に使用します。
- `go_router`: ルーティングに使用します。
- `uuid`: 一意の識別子の生成に使用します。
- `image_picker`: 画像の選択とアップロードに使用します。
- `flutter_image_compress`: 画像の圧縮に使用します。
- `cached_network_image`: 画像のキャッシュと表示に使用します。
- `path_provider`: パスの取得に使用します。
- `path`: パスの操作に使用します。


その他必要なライブラリは随時追加の提案をしてください。

## screens
### image list screen
- 画像の一覧表示
- 画像のアップロードボタン
- 画像の削除機能
- 画像のタップで詳細画面へ遷移
### image detail screen
- 画像の拡大表示
- 画像のメタデータ表示（アップロード日時、サイズなど）
- 画像の削除機能
### upload image screen
- 画像の選択（カメラ、ギャラリー）
- 画像のアップロード処理
- アップロード進捗の表示

# Testing
unit testsとwidget testsは随時実装してください。

# project phases
プロジェクトは以下のフェーズに分けて進めてください。
## Phase 1: Project Setup
ライブラリのインストールと設定
## Phase 2: UI Setup
- 画面遷移の設定
- 各画面の基本的なUIの実装
## Phase 3: local database implementation
- Driftを使用したローカルデータベースの設定
## Phase 4: image management
- 画像のローカル保存と管理
- 画像一覧画面、詳細画面、アップロード画面の実装


# Command
## build_runner
コード生成コマンドは以下を使用してください。
```
dart run build_runner build --delete-conflicting-outputs
```