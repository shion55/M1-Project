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

Interaction は1人の声を1音源で再生します。左手の方位角で録音内の再生位置と空間定位を、右手の仰角でグレインの長さと間隔を操作します。Max の `GRAIN INVERT` で、仰角に対する両方の変化を反転できます。録音停止後に Silero VAD が発話区間を検出し、切り出した音声をメモリ内のみでグラニュラー再生に使用します。体験終了時に一時録音を破棄します。WAV ファイルへの保存・過去録音の読み込み・音声類似検索は行いません。

## Performance

1. Max の `ACTIVE MODE` を Performance に切り替え、DSP を有効にします。メイン画面には選択したモードのパネルが表示されます。
2. `LIVE TAKE` の `RECORD` で開始し、同じボタンの `STOP RECORDING` で停止します。OSC からの操作はボタン表示にも反映されます。録音区間は無音を含めてメモリ上に保持され、停止後に実測した長さで再生位置をマッピングします。録音中は前のテイクを再生でき、次のテイクの確定後に切り替わります。MuBu の録音容量は 60 秒です。容量に達したテイクや DSP が中断したテイクは採用せず、前のテイクを保持します。[OSC 通信仕様](Docs/OSC.md#performance-の録音)
3. `Playback` で再生方式を選びます。`Granular` では、左手の方位角で読み出し位置と定位を、右手の仰角でグレインの長さと間隔を操作します。左手の仰角によるピッチは Interaction パネルの `Pitch on` で有効になります。`Base values` で Interaction の設定と Performance 専用の基準値を切り替えられます。`RIGHT HAND / GRAIN DENSITY` の `Use bounds` と `Invert` はどちらの基準値にも適用されます。
4. `Direct` では `PLAY` で最新の確定テイクを先頭から等速で1回再生し、`STOP` で途中停止します。グレイン用エフェクトの手前で分岐し、Spat5 の音源1へ送ります。左手の方位角で定位を操作できます。新しいテイクが確定すると再生がフェードアウトし、次の `PLAY` から新しいテイクを使います。
5. `PRE-RECORDED MATERIAL` のプレイリストから事前録音素材を再生します。素材の定位は右手の方位角で操作します。

## Interaction パネル

| 項目 | 操作 |
| --- | --- |
| `Record` / `Experience` | 手動で録音、体験を開始・終了します。 |
| `Mute grains` / 波形 | グラニュラー音をミュートできます。波形では素材と再生位置を確認できます。 |
| `Duration (ms)` / `Period (ms)` | グレインの基準の長さと発音間隔です。右手を上げるとグレインが長く、発音間隔が短くなります。 |
| `Random` / `Range (st)` | グレインごとのランダムなピッチ変化を有効にし、範囲を半音で指定します。 |
| `Pos. rand (ms)` | グレインごとの読み出し開始位置をばらつかせます。0 で無効です。Performance では `From Interaction` でこの値を共有し、`Performance custom` で専用の値を使います。 |
| `Slow` / `Range (st)` / `Rate (Hz)` | ゆっくりしたピッチ変調を有効にし、深さと速さを指定します。 |
| 右手の `Use bounds` / `Min (ms)` / `Max (ms)` | 右手で変化させる発音間隔の上下限を指定します。 |
| 右手の `Invert` | 右手の仰角に対するグレイン長と発音間隔の変化方向を反転します。 |
| 左手の `Pitch on` / `Range (st)` / `Invert` | 左手の仰角でピッチを変える機能を有効にし、変化幅と方向を指定します。 |
| `GRAIN EFFECTS` | Interaction 用のエフェクトラックを開きます。 |

## グラニュラーエフェクト

両モードの `GRAIN EFFECTS` から、それぞれのラックを開きます。ノブをドラッグして値を変え、Shift を押しながらドラッグすると微調整できます。各エフェクトのトグルで個別に有効化し、`BYPASS ALL` でラック全体をバイパスできます。設定はモードごとに独立しており、メイン画面の `SAVE`、`LOAD`、`RESET DEFAULTS` でまとめて管理します。

ラックはグラニュラー出力に Filter、Resonator、Chorus、Ring Modulation、Delay、Reverb の順に適用されます。Delay と Reverb はグレインの発音停止後も余韻を出力し、ラックの後段で Spat5 が空間定位と残響を処理します。

既存の `Max/recordings/` のローカル録音は削除せず、従来どおり Git 管理から除外します。

`Archive/` の旧パッチを動かす場合は、`Archive/recordings/` を作り、必要な WAV のコピーを置いてください。旧パッチの読み書きはこのフォルダー内で行います。旧版の一部は Kontakt 8 とローカルのスナップショットを参照します。NMF 実験パッチは FluCoMa の `fluid.bufnmf~` を使います。
