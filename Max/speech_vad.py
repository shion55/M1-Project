"""Read mono float32 PCM from stdin and print detected spans in source frames."""

import io
import json
import sys
import wave

import numpy as np

from faster_whisper.audio import decode_audio
from faster_whisper.vad import VadOptions, get_speech_timestamps


RMS_THRESHOLD = 10 ** (-45 / 20)  # -45 dBFS for normalized float PCM


def detect_audible_span(samples, sample_rate):
    window_frames = round(sample_rate * 0.01)
    padding_frames = round(sample_rate * 0.15)
    first = None
    last = 0
    for start in range(0, len(samples), window_frames):
        end = min(start + window_frames, len(samples))
        window = samples[start:end]
        rms = np.sqrt(np.mean(np.square(window)))
        if rms > RMS_THRESHOLD:
            if first is None:
                first = start
            last = end

    if first is None:
        return []
    return [[max(0, first - padding_frames), min(len(samples), last + padding_frames)]]


def detect(samples, sample_rate):
    if not len(samples):
        return []

    # Resample only the detector input. Max keeps the original samples for playback.
    pcm = np.rint(np.clip(samples, -1, 1) * 32767).astype("<i2")
    with io.BytesIO() as wav:
        with wave.open(wav, "wb") as writer:
            writer.setparams((1, 2, sample_rate, 0, "NONE", ""))
            writer.writeframes(pcm.tobytes())
        wav.seek(0)
        audio = decode_audio(wav, sampling_rate=16000)

    options = VadOptions(
        min_speech_duration_ms=150,
        min_silence_duration_ms=250,
        speech_pad_ms=50,
    )
    spans = []
    for segment in get_speech_timestamps(audio, options, sampling_rate=16000):
        start = max(0, round(segment["start"] * sample_rate / 16000))
        end = min(len(samples), round(segment["end"] * sample_rate / 16000))
        if start >= end:
            continue
        if spans and start <= spans[-1][1]:
            spans[-1][1] = max(spans[-1][1], end)
        else:
            spans.append([start, end])
    return spans or detect_audible_span(samples, sample_rate)


if __name__ == "__main__":
    rate = int(sys.argv[1])
    if not 8000 <= rate <= 384000:
        raise ValueError("Unsupported input sample rate")
    samples = np.frombuffer(sys.stdin.buffer.read(), dtype="<f4")
    print(json.dumps(detect(samples, rate)))
