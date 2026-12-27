# OSC 通信仕様

現行の [Max パッチ](../Max/Voice-Multichannerl-mubu.maxpat)、[Unity の送信コード](../M1projectUnity/Assets/Scripts/OSCManager.cs)、[Max のトラッキング受信コード](../Max/v13_arms_step1.js)で確認できる仕様です。

| 送信元 | 宛先 | プロトコル |
| --- | --- | --- |
| Unity | Max の IPv4 アドレス、ポート `9000` | OSC over UDP |
| Performance の録音コントローラー | Max の IPv4 アドレス、ポート `9000` | OSC over UDP |
| 外部身体トラッカー | Max の IPv4 アドレス、ポート `9010` | OSC over UDP |

Max のトラッキングテスト中は Unity と外部トラッカーの入力が遮断されます。Performance の録音信号はテスト中も使用できます。

## Unity から Max へ

Unity は 1 メッセージにつき OSC int32（型タグ `,i`、ビッグエンディアン）を 1 個送信します。シーンの既定値は `127.0.0.1:9000` です。デバッグパネルで保存した送信先は PlayerPrefs から読み込まれます。

| OSC アドレス | 値と意味 |
| --- | --- |
| `/record` | `1` 録音開始、`0` 停止。 |
| `/experience` | `1` 体験開始、`0` 終了。一時録音の再生を開始し、終了時に破棄する。 |
| `/test` | デバッグパネルが `1` を送信。現行 Max パッチにはこのアドレス専用の処理がない。受信の確認は Max 側で行う。 |

## Performance の録音

Max の UDP `9000` に、アドレス `/performance/record` と OSC int32 引数（型タグ `,i`）1 個を送ります。同じ端末からの宛先は `127.0.0.1:9000` です。

| 引数 | 操作 |
| --- | --- |
| `1` | 録音開始。Max が Performance モードで DSP が有効なときに受け付けます。 |
| `0` | 進行中の録音を終了します。録音中にモードを切り替えた場合も停止できます。 |

Max の `RECORD` トグルも同じ録音操作です。録音中は `STOP RECORDING` と表示され、OSC で操作した場合もトグルが同期します。録音中の開始信号、停止後の重複した停止信号、完了処理中の開始信号は無視されます。このアドレスは録音専用です。

## 外部トラッキングから Max へ

`p oscfrompython` の UDP `9010` から `v13_arms_step1.js` に渡るメッセージです。数値の条件は Max 側の検証に基づきます。送信側の実装、座標系、角度の単位、更新周期は未確認です。

| OSC アドレス | 引数と処理 |
| --- | --- |
| `/tracking/session` | 整数のセッション ID。変更時に割り当てとフレーム履歴をリセット。 |
| `/tracking/frame` | 0 以上の整数フレーム番号。処理済みの番号より大きい値でフレームを開始。 |
| `/tracking/active_count` | 0 以上の整数。稼働中の人物数。 |
| `/tracking/active_ids` | 重複のない正整数の人物 ID の列。`active_count` と件数が一致すると割り当てを更新。`active_count` が 0 なら全員解除。 |
| `/tracking/person/<id>/active` | `1` で有効、`0` で割り当て解除。 |
| `/tracking/person/<id>/{right,left}/{room_az,room_up}` | 左右の腕の方位・仰角に使う有限数値。 |
| `/tracking/person/<id>/{right,left}/{az_valid,up_valid}` | `1` かつ人物が有効なときに対応する角度を反映。 |
| `/tracking/person/<id>/frame` | 現在のフレーム番号。同じ人物の直前までのフィールドを確定。 |
| `/tracking/v13/frame_end` | 現在のフレーム番号。人物データと割り当てを Max に反映。 |

フレーム開始後に人数・ID と各人物のデータを送り、各人物の `/frame`、全体の `/tracking/v13/frame_end` の順で確定します。Max は1人だけを操作対象に割り当てます。割り当て中のIDを優先し、対象が解除された場合に別の有効なIDを割り当てます。有効な `frame_end` が約 800 ms 以上途切れると割り当てがリセットされます。
