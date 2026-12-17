using UnityEngine;
using TMPro;
public class RecordingController : MonoBehaviour
{
    [Header("References")]
    [SerializeField] private OSCManager oscManager;
    [SerializeField] private AppFlowController appFlowController;
    [Header("Panels")]
    [SerializeField] private GameObject recordingPanel;
    [Header("Recording Settings")]
    [SerializeField, Min(0.1f)]
    private float RecordingDuration = 7f;

    private const string DurationPrefKey = "M1.Recording.Duration";
    public float RecordingDurationSeconds => RecordingDuration;

    public bool IsRecording { get; private set; }
    public bool IsRecordFinished { get; private set; }

    private RecordingView view;
    private double deadline;

    internal void ApplyLanguage(M1Copy copy, TMP_FontAsset font)
    {
        if (view == null)
        {
            view = recordingPanel.AddComponent<RecordingView>();
            view.Build(this,font);
        }
        view.Localize(copy, font);
    }

    private void Awake()
    {
        RecordingDuration = Mathf.Clamp(PlayerPrefs.GetFloat(DurationPrefKey, RecordingDuration), 3f, 60f);
    }

    public bool TrySaveRecordingDuration(float seconds, out string error)
    {
        if (IsRecording) { error = "録音中は変更できません。"; return false; }
        if (seconds < 3f || seconds > 60f) { error = "録音時間は3～60秒で指定してください。"; return false; }
        RecordingDuration = seconds;
        PlayerPrefs.SetFloat(DurationPrefKey, seconds);
        PlayerPrefs.Save();
        error = null;
        return true;
    }

    internal bool StartRecording()
    {
        if (!isActiveAndEnabled || IsRecording || IsRecordFinished || !view.isActiveAndEnabled ||
            M1Presentation.Instance.IsTransitioning ||
            appFlowController.CurrentConsent == AppFlowController.ConsentMode.None ||
            !TrySendRecordCommand(1)) return false;

        IsRecording = true;
        deadline = Time.realtimeSinceStartupAsDouble + RecordingDuration;
        view.Hold();
        return true;
    }

    private void Update()
    {
        if (IsRecording && Time.realtimeSinceStartupAsDouble >= deadline) StopRecording();
    }

    public void StopRecording()
    {
        if (!IsRecording) return;
        IsRecording = false;
        if (!TrySendRecordCommand(0))
        {
            view.ResetView();
            return;
        }
        IsRecordFinished = true;
        view.Release();
    }

    private void OnApplicationPause(bool paused) { if (paused) StopRecording(); }
    private void OnApplicationFocus(bool focused) { if (!focused) StopRecording(); }
    private void OnDisable() { if (IsRecording) ResetRecording(); }

    public void ResetRecording()
    {
        if (IsRecording) TrySendRecordCommand(0);
        IsRecording = IsRecordFinished = false;
        if (view != null) view.ResetView();
    }

    public void RetryRecording()
    {
        if (IsRecording || !IsRecordFinished || !view.CanChoose)
            return;

        IsRecordFinished = false;
        view.Retry();
    }

    public void StartExperience()
    {
        if (IsRecording || !IsRecordFinished || !view.CanChoose)
            return;

        view.SendVoice(appFlowController.ShowDescription2);
    }

    private bool TrySendRecordCommand(int value)
    {
        if (oscManager == null)
        {
            Debug.LogError(
                "[Recording] OSCManagerが未設定です。", this);
            return false;
        }

        if (!oscManager.TrySendInt(
            "/record", value, out string error))
        {
            Debug.LogError(
                "[Recording] OSC送信失敗: " + error, this);
            return false;
        }

        return true;
    }

}
