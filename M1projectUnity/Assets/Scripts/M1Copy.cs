internal enum M1Language { Japanese, English, Chinese }

internal sealed class M1Copy
{
    public string[] Intro { get; }
    public string[] Words { get; }
    public string Operation { get; }
    public string Start { get; }
    public string Next { get; }
    public string Instrument { get; }
    public string Prompt { get; }
    public string RecordLabel { get; }
    public string Record { get; }
    public string Recording { get; }
    public string Retry { get; }
    public string End { get; }

    private M1Copy(string[] intro, string[] words, string operation,
        string start, string next, string instrument,
        string prompt, string recordLabel, string record, string recording, string retry, string end)
    {
        Intro = intro;
        Words = words;
        Operation = operation;
        Start = start;
        Next = next;
        Instrument = instrument;
        Prompt = prompt;
        RecordLabel = recordLabel;
        Record = record;
        Recording = recording;
        Retry = retry;
        End = end;
    }

    public static M1Copy For(M1Language language) => Versions[(int)language];

    private static readonly M1Copy[] Versions =
    {
        new M1Copy(
            new[] { "ひとつの言葉を声にして、", "空間へ送り出します。", "両手を動かしながら、", "あなたの<color=#476B80><b>声</b></color>を探してみましょう。", "録音は体験中のみ使用し、保存しません。" },
            "ひかり 水 風 石 雲 雨 土 空 海 音 影 ゆれる ひらく とける めぐる ふれる いま あした むこう とおく ここ ふわり さらさら ぬくもり".Split(' '),
            "スピーカーの円の中央に立ち、\nゆっくりと両手を伸ばしてみてください。\n\n手の高さや向きを変えながら、\nあなたの声を探してみましょう。",
            "はじめる", "次へ", "そばにある楽器を鳴らしてもかまいません。",
            "思い浮かんだ言葉をひとつ、\n声にしてみてください。", "録音", "ボタンを長押しして録音", "指を離すと録音終了", "もう一度", "おわる"),
        new M1Copy(
            new[] { "Speak a single word.", "Let your voice float into the space.", "Move both hands to find", "your <color=#476B80><b>voice</b></color> again.", "Your recording will not be saved." },
            "light water wind stone cloud rain earth sky ocean sound shadow sway open melt circle touch now tomorrow beyond far here softly rustle warmth".Split(' '),
            "Stand in the center of the speaker circle.\nSlowly reach out with both hands.\n\nTry different heights and directions\nas you search for your voice.",
            "Start", "Next", "You can also play an instrument nearby.",
            "Think of a word\nand say it out loud.", "Record", "Press and hold to record", "Release to stop recording", "Try again", "Finish"),
        new M1Copy(
            new[] { "说出一个词，", "让声音飘向四周。", "轻轻移动双手，", "寻找自己的<color=#476B80><b>声音</b></color>。", "录音仅供本次体验使用，不会保存。" },
            "光 水 风 石头 云 雨 泥土 天空 海 声音 影子 摇曳 绽开 融化 循环 触摸 此刻 明天 彼岸 远方 这里 轻轻 沙沙 温暖".Split(' '),
            "请站在扬声器围成的圆圈中央，\n慢慢伸出双手。\n\n试着改变双手的高度和方向，\n寻找自己的声音。",
            "开始", "下一步", "也可以演奏身边的乐器。",
            "想一个词，\n试着把它说出来。", "录音", "长按按钮录音", "松手结束录音", "再来一次", "结束")
    };
}
