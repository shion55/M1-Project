# M1-Project

Unity が体験画面を表示し、同意・録音・体験の操作を OSC で Max に送ります。Max は音声の取り込み、録音の保存・読み込み、グラニュラー処理と 8 チャンネル出力を担当します。身体トラッキングは外部システムから Max に届きます。Ableton Live のセットは録音素材の制作に使います。

## ディレクトリ構成

```text
M1-Project/
├── Max/
│   ├── Voice-Multichannerl-mubu.maxpat
│   ├── *.js
│   └── recordings/    実行時の WAV を保存するローカルフォルダー
├── M1projectUnity/    Unity プロジェクト
├── Tracking/         外部トラッキングとの接続案内
├── Ableton/          Live セットと音源素材
├── Archive/          旧 Max パッチ、専用スクリプト、NMF 実験
├── Docs/
│   └── OSC.md
├── README.md
├── .gitignore
└── .gitattributes
```

## 使用ソフトウェア

| ソフトウェア | リポジトリで確認できるバージョン・依存関係 |
| --- | --- |
| Cycling ’74 Max | 現行パッチは Max 9.1.4 で保存。MuBu と Spat5 が必要。 |
| Unity | `6000.4.2f1`。Android 向けにビルドする場合は Unity Hub で Android Build Support を追加。 |
| Ableton Live | `recordingforAI.als` は Live 12.4.7 で保存。 |
| Git LFS | Unity の大型アセットや Ableton の WAV 素材を取得するために使用。 |

## 起動

1. チェックアウト後に `git lfs pull` を実行します。
2. Max に MuBu と Spat5 を導入します。発話区間の検出に使う Python に `python -m pip install faster-whisper==1.2.1` で依存関係を入れ、[`Max/Voice-Multichannerl-mubu.maxpat`](Max/Voice-Multichannerl-mubu.maxpat) を開きます。Max のオーディオ設定でマイク入力と出力 1〜8 を割り当て、DSP を有効にします。Max が別の Python を使う場合は、起動前に環境変数 `M1_VAD_PYTHON` に対象の Python 実行ファイルのフルパスを指定します。
3. Unity Hub で `M1projectUnity/` を開き、`Assets/Scenes/M1.unity` を開いて Play します。同じ端末で Max を起動する場合、シーンの既定の送信先は `127.0.0.1:9000` です。別端末から送る場合は、隠しデバッグ領域（シーン上の `DebugOpenArea`）を 5 秒長押しし、Max 側の IPv4 アドレスとポート `9000` を設定して保存します。
4. 身体トラッキングを使う場合は、[外部トラッカーの接続案内](Tracking/README.md)に従って送信先を設定します。Unity と身体トラッキングの受信条件は [OSC 通信仕様](Docs/OSC.md)に記載しています。
5. 録音素材を編集する場合は、Ableton Live で [`recordingforAI.als`](Ableton/recordingforAI%20Project/recordingforAI.als) を開きます。音源はセットからの相対パス `Samples/Recorded/` にあります。

## ローカル録音

録音停止後に Silero VAD が発話区間を検出し、元のサンプルレートで切り出した音声をグラニュラー再生に使います。保存に同意した場合は、体験開始と解析完了の両方を待って、同じ音声を `Max/recordings/speech_0001.wav` 形式で保存します。発話が見つからない場合は再生・保存を行いません。`Max/recordings/.gitignore` が録音ファイルを Git 管理から除外します。旧構成から移行する別の作業コピーでは、ブランチを切り替える前にルートの `recordings/` をリポジトリ外に退避し、切り替え後に `Max/recordings/` に戻してください。

`Archive/` の旧パッチを動かす場合は、`Archive/recordings/` を作り、必要な WAV のコピーを置いてください。旧パッチの読み書きはこのフォルダー内で行います。旧版の一部は Kontakt 8 とローカルのスナップショットを参照します。NMF 実験パッチは FluCoMa の `fluid.bufnmf~` を使います。
