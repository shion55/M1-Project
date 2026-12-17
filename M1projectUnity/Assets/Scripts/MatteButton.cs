using DG.Tweening;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

// The shader compresses the visible surface without moving the input rectangle.
public sealed class MatteButton : MonoBehaviour, IPointerDownHandler, IPointerUpHandler, IPointerExitHandler
{
    private static readonly int Touch = Shader.PropertyToID("_Touch");
    private Material surface;
    private Button button;
    private RectTransform label;
    private Tween motion;
    private int? pointer;
    private float depth;

    internal static MatteButton Attach(Image image, TMP_Text text, Button button = null)
    {
        if (!image.TryGetComponent<MatteButton>(out var press))
            press = image.gameObject.AddComponent<MatteButton>();
        if (press.surface != null) return press;

        press.button = button;
        press.label = text.rectTransform;
        press.surface = new Material(VoiceIllustration.Membrane());
        press.surface.SetFloat("_Form",0);
        // The recording quad has extra room for the moving edge of the orb.
        press.surface.SetFloat("_Radius",button != null ? .996f : 360f/418f);
        image.material = press.surface;
        return press;
    }

    public void OnPointerDown(PointerEventData e)
    {
        // Recording uses the existing RecordTouch callbacks, including timeouts.
        if (button == null || !button.IsInteractable() || pointer.HasValue ||
            e.button != PointerEventData.InputButton.Left) return;
        pointer = e.pointerId;
        SetPressed(true);
    }

    public void OnPointerExit(PointerEventData e) => OnPointerUp(e);

    public void OnPointerUp(PointerEventData e)
    {
        if (pointer != e.pointerId) return;
        pointer = null;
        SetPressed(false);
    }

    internal void SetPressed(bool pressed)
    {
        motion?.Kill();
        motion = DOVirtual.Float(depth, pressed ? 1 : 0, pressed ? .13f : .34f, Apply)
            .SetEase(pressed ? Ease.OutSine : Ease.OutCubic).SetUpdate(true);
    }

    private void Apply(float value)
    {
        depth = value;
        surface.SetFloat(Touch,value);
        label.localScale = Vector3.one * (1 - .029f*value);
    }

    internal void ResetPress()
    {
        motion?.Kill();
        pointer = null;
        if (surface != null && label != null) Apply(0);
    }

    private void OnDisable() => ResetPress();

    private void OnDestroy()
    {
        if (surface != null) Destroy(surface);
    }
}
