internal enum M1Language { Japanese, English, Chinese }

internal sealed class M1Copy
{
    public string[] Intro { get; }
    public string[] Consent { get; }
    public string[] Words { get; }
    public string Operation { get; }
    public string Start { get; }
    public string Next { get; }
    public string Back { get; }
    public string NoSave { get; }
    public string Instrument { get; }
    public string Save { get; }
    public string Prompt { get; }
    public string RecordLabel { get; }
    public string Record { get; }
    public string Recording { get; }
    public string Retry { get; }
    public string End { get; }

    private M1Copy(string[] intro, string[] consent, string[] words, string operation,
        string start, string next, string back, string noSave, string instrument, string save,
        string prompt, string recordLabel, string record, string recording, string retry, string end)
    {
        Intro = intro;
        Consent = consent;
        Words = words;
        Operation = operation;
        Start = start;
        Next = next;
        Back = back;
        NoSave = noSave;
        Instrument = instrument;
        Save = save;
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
            new[] { "ひとつの言葉を声にして、", "空間へ送り出します。", "両手を動かしながら、", "あなたの<color=#476B80><b>声</b></color>を探してみましょう。" },
            new[] { "この作品には、これまでに訪れた人たちの声が残されています。", "あなたの声も、この作品に残しますか？", "残された声は、これから訪れる人たちの体験の一部になります。", "残さない場合も、同じように体験できます。", "その場合も、体験のために一時的に録音します。" },
            "ひかり 水 風 石 雲 雨 土 空 海 音 影 ゆれる ひらく とける めぐる ふれる いま あした むこう とおく ここ ふわり さらさら ぬくもり".Split(' '),
            "スピーカーの円の中央に立ち、\nゆっくりと両手を伸ばしてみてください。\n\n手の高さや向きを変えながら、\nあなたの声を探してみましょう。",
            "はじめる", "次へ", "体験をやめる", "残さない", "そばにある楽器を鳴らしてもかまいません。", "残す",
            "思い浮かんだ言葉をひとつ、\n声にしてみてください。", "録音", "ボタンを長押しして録音", "指を離すと録音終了", "もう一度", "おわる"),
        new M1Copy(
            new[] { "Speak a single word.", "Let your voice float into the space.", "Move both hands to find", "your <color=#476B80><b>voice</b></color> again." },
            new[] { "This work holds the voices of people who came before you.", "Would you like to leave your voice here too?", "Your saved voice will be part of what future visitors hear.", "You can have the same experience without saving your voice.", "We’ll still record it temporarily for your experience." },
            "light water wind stone cloud rain earth sky ocean sound shadow sway open melt circle touch now tomorrow beyond far here softly rustle warmth".Split(' '),
            "Stand in the center of the speaker circle.\nSlowly reach out with both hands.\n\nTry different heights and directions\nas you search for your voice.",
            "Start", "Next", "End experience", "Don’t save", "You can also play an instrument nearby.", "Save",
            "Think of a word\nand say it out loud.", "Record", "Press and hold to record", "Release to stop recording", "Try again", "Finish"),
        new M1Copy(
            new[] { "说出一个词，", "让声音飘向四周。", "轻轻移动双手，", "寻找自己的<color=#476B80><b>声音</b></color>。" },
            new[] { "这件作品保留了以往来访者的声音。", "你也愿意把自己的声音留在作品里吗？", "留下的声音将成为后来者体验的一部分。", "即使不保留声音，你也能获得同样的体验。", "即使选择不保留，我们也会为本次体验临时录音。" },
            "光 水 风 石头 云 雨 泥土 天空 海 声音 影子 摇曳 绽开 融化 循环 触摸 此刻 明天 彼岸 远方 这里 轻轻 沙沙 温暖".Split(' '),
            "请站在扬声器围成的圆圈中央，\n慢慢伸出双手。\n\n试着改变双手的高度和方向，\n寻找自己的声音。",
            "开始", "下一步", "结束体验", "不保留", "也可以演奏身边的乐器。", "保留",
            "想一个词，\n试着把它说出来。", "录音", "长按按钮录音", "松手结束录音", "再来一次", "结束")
    };
}
