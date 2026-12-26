# M1-Project

Unity が体験画面を表示し、録音・体験の操作を OSC で Max に送ります。Max は音声の取り込み、一時録音、グラニュラー処理と 8 チャンネル出力を担当します。身体トラッキングは外部システムから Max に届きます。Ableton Live のセットは録音素材の制作に使います。

## ディレクトリ構成

```text
M1-Project/
├── Max/
│   ├── Voice-Multichannerl-mubu.maxpat
│   ├── *.js
│   └── recordings/    旧録音の保護用（現行パッチは読み書きしない）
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

## 一時録音

Interaction は1人の声を1音源で再生します。左手の方位角で録音内の再生位置と空間定位を、右手の仰角でグレインの長さと間隔を操作します。Max の `GRAIN INVERT` で、仰角に対する両方の変化を反転できます。録音停止後に Silero VAD が発話区間を検出し、切り出した音声をメモリ内のみでグラニュラー再生に使用します。体験終了時に一時録音を破棄します。WAV ファイルへの保存・過去録音の読み込み・音声類似検索は行いません。Performance の録音バッファと事前録音再生は維持します。

既存の `Max/recordings/` のローカル録音は削除せず、従来どおり Git 管理から除外します。

`Archive/` の旧パッチを動かす場合は、`Archive/recordings/` を作り、必要な WAV のコピーを置いてください。旧パッチの読み書きはこのフォルダー内で行います。旧版の一部は Kontakt 8 とローカルのスナップショットを参照します。NMF 実験パッチは FluCoMa の `fluid.bufnmf~` を使います。
