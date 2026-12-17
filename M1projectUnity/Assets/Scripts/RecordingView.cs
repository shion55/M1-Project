using DG.Tweening;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using static VoiceIllustration;

public sealed class RecordingView : MonoBehaviour
{
    private RecordingController controller;
    private M1Copy copy;
    private TMP_Text prompt, note, hint, retry, next, caption;
    private readonly TMP_Text[] words = new TMP_Text[6];
    private readonly Tween[] drift = new Tween[6];
    private CanvasGroup instructions, backdrop, choices, voice;
    private Material membrane;
    private Tween formation;
    private static readonly int Form = Shader.PropertyToID("_Form");
    private MatteButton press;
    private RecordTouch touch;
    private Tween motion, reveal;
    private RectTransform body;

    private static TMP_Text Label(Transform parent, float y, float width, float height, float size)
    {
        var rt = Rect(parent,"Label",.5f,y,width,height);
        var label = rt.gameObject.AddComponent<TextMeshProUGUI>();
        label.color = M1Palette.Ink;
        label.alignment = TextAlignmentOptions.Center;
        label.raycastTarget = false;
        label.textWrappingMode = TextWrappingModes.NoWrap;
        label.enableAutoSizing = true;
        label.fontSizeMin = size*.65f;
        label.fontSizeMax = size;
        return label;
    }

    private CanvasGroup Layer(string title)
    {
        var layer = Rect(transform,title,.5f,.5f,0,0);
        layer.anchorMin = Vector2.zero;
        layer.anchorMax = Vector2.one;
        return layer.gameObject.AddComponent<CanvasGroup>();
    }

    internal void Build(RecordingController owner, TMP_FontAsset font)
    {
        controller = owner;
        instructions = Layer("Invitation");
        prompt = Label(instructions.transform,.855f,1500,192,72);
        note = Label(instructions.transform,.722f,1500,68,40);
        note.color = M1Palette.Note;
        hint = Label(instructions.transform,.159f,1400,103,54);
        backdrop = Layer("Words");
        for(int i=0;i<words.Length;i++)
        {
            words[i] = Label(backdrop.transform,.5f,330,75,42);
            words[i].color = M1Palette.Word;
        }

        var pad = Rect(transform,"Hold",.5f,.46f,360,360);
        var hitArea = pad.gameObject.AddComponent<Image>();
        hitArea.color = Color.clear;
        hitArea.canvasRenderer.cullTransparentMesh = false;
        touch = pad.gameObject.AddComponent<RecordTouch>();
        touch.Owner = owner;
        body = Rect(pad,"Breath",.5f,.5f,360,360);
        voice = body.gameObject.AddComponent<CanvasGroup>();
        var surface = Orb(body,418);
        caption = Label(body,.5f,285,120,68);
        press = MatteButton.Attach(surface,caption);
        membrane = surface.material;

        choices = Layer("Review");
        var band = (RectTransform)choices.transform;
        band.anchorMin = new Vector2(.08f,.145f);
        band.anchorMax = new Vector2(.92f,.145f);
        band.sizeDelta = new Vector2(0,M1Presentation.ChoiceDiameter);
        var row = choices.gameObject.AddComponent<HorizontalLayoutGroup>();
        row.childAlignment = TextAnchor.MiddleCenter;
        row.childForceExpandWidth = row.childForceExpandHeight = false;
        row.childControlWidth = row.childControlHeight = true;
        row.spacing = 164;
        retry = M1Presentation.Choice(row.transform,"",font,owner.RetryRecording).GetComponentInChildren<TMP_Text>();
        next = M1Presentation.Choice(row.transform,"",font,owner.StartExperience).GetComponentInChildren<TMP_Text>();
    }

    internal void Localize(M1Copy value, TMP_FontAsset font)
    {
        copy = value;
        AppFlowController.UpdateText(caption,copy.RecordLabel,font);
        AppFlowController.UpdateText(prompt,copy.Prompt,font);
        AppFlowController.UpdateText(note,copy.Instrument,font);
        AppFlowController.UpdateText(hint,copy.Record,font);
        AppFlowController.UpdateText(next,copy.Next,font);
        AppFlowController.UpdateText(retry,copy.Retry,font);
        foreach (var word in words) word.font = font;
    }

    private void OnEnable() { if (copy != null) ResetView(); }

    private void OnDisable()
    {
        if (controller != null && controller.IsRecording) controller.ResetRecording();
        ClearMotion();
    }

    private void ClearMotion()
    {
        motion?.Kill();
        reveal?.Kill();
        formation?.Kill();
        foreach (var tween in drift) tween?.Kill();
    }

    internal void ResetView()
    {
        ClearMotion();
        touch.Clear();
        touch.enabled = true;
        body.anchoredPosition = Vector2.zero;
        body.localScale = Vector3.one;
        membrane.SetFloat(Form,0);
        press.ResetPress();
        caption.alpha = 1;
        instructions.alpha = backdrop.alpha = voice.alpha = 1;
        choices.alpha = 0;
        choices.interactable = choices.blocksRaycasts = false;
        hint.text = copy.Record;
        if (isActiveAndEnabled)
            for(int i=0;i<words.Length;i++) FloatWord(i,Random.Range(0f,.65f));
    }

    private void FloatWord(int index, float delay)
    {
        var label = words[index];
        string candidate;
        do candidate = copy.Words[Random.Range(0,copy.Words.Length)];
        while (System.Array.Exists(words,w=>w.text == candidate));
        label.text = candidate;
        label.alpha = 0;
        var rt = label.rectTransform;
        float x = Random.Range(.135f,.225f);
        float y = .245f + .177f*(index/2) + Random.Range(-.025f,.025f);
        rt.anchorMin = rt.anchorMax = new Vector2(index%2==0 ? x : 1-x,y);
        rt.anchoredPosition = Vector2.down*20;
        float duration = Random.Range(5f,9f);
        drift[index] = DOTween.Sequence().SetUpdate(true).SetDelay(delay)
            .Append(rt.DOAnchorPos(new Vector2(Random.Range(-24,24),24),duration).SetEase(Ease.InOutSine))
            .Join(label.DOFade(.94f,1.25f).SetEase(Ease.InOutSine))
            .Insert(duration-1.35f,label.DOFade(0,1.35f).SetEase(Ease.InOutSine))
            .OnComplete(()=>FloatWord(index,Random.Range(.12f,.72f)));
    }

    internal void Hold()
    {
        hint.text = copy.Recording;
        reveal = backdrop.DOFade(0,.48f).SetUpdate(true).OnComplete(() =>
        {
            foreach (var tween in drift) tween?.Kill();
        });
        // Release never restarts this tween, even if the user lifts immediately.
        press.SetPressed(true);
        formation = DOTween.Sequence().SetUpdate(true)
            .Append(caption.DOFade(0,.4f).SetEase(Ease.InOutSine))
            .Insert(0,membrane.DOFloat(1,Form,1.32f).SetEase(Ease.InOutSine));
    }

    internal void Release()
    {
        touch.Clear();
        touch.enabled = false;
        press.SetPressed(false);
        float remaining = formation.IsActive() ? formation.Duration()-formation.Elapsed() : 0;
        motion = DOTween.Sequence().SetUpdate(true)
            .Append(instructions.DOFade(0,.48f))
            .Insert(Mathf.Max(.34f,remaining-.44f),choices.DOFade(1,.44f).SetEase(Ease.InOutSine))
            .OnComplete(() =>
            {
                choices.interactable = choices.blocksRaycasts = true;
                motion = DOVirtual.Float(0,Mathf.PI*2,10,t =>
                    body.anchoredPosition = new Vector2(6*Mathf.Sin(t),10*Mathf.Sin(2*t)))
                    .SetEase(Ease.Linear).SetLoops(-1).SetUpdate(true);
            });
    }

    private Sequence LeaveReview()
    {
        choices.interactable = choices.blocksRaycasts = false;
        motion?.Kill();
        return DOTween.Sequence().SetUpdate(true).Append(choices.DOFade(0,.27f));
    }

    internal bool CanChoose => isActiveAndEnabled && choices.interactable;

    internal void Retry()
    {
        hint.text = copy.Record;
        backdrop.alpha = 1;
        for(int i=0;i<words.Length;i++) FloatWord(i,Random.Range(.12f,.54f));
        motion = LeaveReview()
            .Join(body.DOAnchorPos(Vector2.zero,.84f).SetEase(Ease.InOutSine))
            .Join(membrane.DOFloat(0,Form,.92f).SetEase(Ease.InOutSine))
            .Insert(.52f,caption.DOFade(1,.4f).SetEase(Ease.InOutSine))
            .Insert(.22f,instructions.DOFade(1,.62f))
            .OnComplete(()=>touch.enabled = true);
    }

    internal void SendVoice(TweenCallback finished)
    {
        var origin = body.anchoredPosition;
        float rise = ((RectTransform)transform).rect.height*.56f+120;
        motion = LeaveReview()
            .Join(body.DOScale(.91f,.28f).SetEase(Ease.InOutSine))
            .Insert(.28f,body.DOScale(1.045f,.56f).SetEase(Ease.OutSine))
            .Insert(.84f,body.DOScale(.84f,1.58f).SetEase(Ease.InOutSine))
            .Insert(.28f,DOVirtual.Float(0,1,2.14f,t =>
                body.anchoredPosition = origin + new Vector2(29*Mathf.Sin(7*t)*Mathf.Sin(Mathf.PI*t),rise*t*t*(2-t)))
                .SetEase(Ease.Linear))
            .Insert(1.12f,voice.DOFade(0,1.3f).SetEase(Ease.InOutSine))
            .OnComplete(finished);
    }
}

public sealed class RecordTouch : MonoBehaviour, IPointerDownHandler, IPointerUpHandler, IPointerExitHandler, ICanvasRaycastFilter
{
    internal RecordingController Owner;
    private int? pointer;

    public bool IsRaycastLocationValid(Vector2 point, Camera camera)
    {
        var rt = (RectTransform)transform;
        return RectTransformUtility.ScreenPointToLocalPointInRectangle(rt,point,camera,out var local)
            && local.magnitude <= rt.rect.width*.5f;
    }

    public void OnPointerDown(PointerEventData e)
    {
        if (!pointer.HasValue && e.button == PointerEventData.InputButton.Left && Owner.StartRecording())
            pointer = e.pointerId;
    }

    public void OnPointerUp(PointerEventData e) => End(e);
    public void OnPointerExit(PointerEventData e) => End(e);
    private void End(PointerEventData e)
    {
        if (pointer == e.pointerId) Owner.StopRecording();
    }
    internal void Clear() => pointer = null;
    private void OnDisable() { if (pointer.HasValue && Owner != null) Owner.StopRecording(); }
}
