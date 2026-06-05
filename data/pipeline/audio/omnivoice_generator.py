"""
pipeline/audio/omnivoice_generator.py
─────────────────────────────────────────────────────────────────────
Stage 4: Audio Generation with k2-fsa/OmniVoice

OmniVoice (part of icefall) is a state-of-the-art TTS model.
We use Zero-Shot Voice Cloning to generate audio for our vocab/sentences
using a single 3-5 second reference WAV of a native speaker.

Workflow:
1. Read vocab_nodes.jsonl or grammar_nodes.jsonl
2. Extract the Japanese text to synthesize.
3. Pass text + reference voice to OmniVoice.
4. Save as .mp3.
5. (Optional) Upload to S3/Supabase and attach URL to the node properties.
"""

import json
import os
from pathlib import Path

from loguru import logger
from tqdm import tqdm

try:
    import soundfile as sf
    from pydub import AudioSegment
    import torch
    import torchaudio
    # Assuming OmniVoice is installed locally from icefall
    # import omnivoice 
except ImportError:
    logger.error("Missing audio dependencies. Check pipeline/audio/README.md")

# ── Config ────────────────────────────────────────────────────────────
OMNIVOICE_DIR = os.getenv("OMNIVOICE_MODEL_DIR", "./models/omnivoice")
SPEAKER_REF = os.getenv("SPEAKER_REFERENCE_WAV", "./sources/speaker_ref.wav")
AUDIO_OUT_DIR = Path(os.getenv("AUDIO_OUTPUT_DIR", "./output/audio"))

INPUT_JSONL = Path("./output/nodes/vocab_nodes.jsonl")


class OmniVoiceSynthesizer:
    def __init__(self):
        logger.info("Initializing OmniVoice Synthesizer...")
        if not os.path.exists(SPEAKER_REF):
            raise FileNotFoundError(f"Speaker reference not found: {SPEAKER_REF}")
        
        # Mock initialization for the skeleton
        # self.model = omnivoice.load_model(OMNIVOICE_DIR)
        # self.ref_audio, self.ref_sr = torchaudio.load(SPEAKER_REF)
        self.device = "cuda" if torch.cuda.is_available() else "mps" if torch.backends.mps.is_available() else "cpu"
        logger.info(f"Using device: {self.device}")

    def synthesize(self, text: str, output_path: Path):
        """Generate speech and save to MP3."""
        # 1. Generate waveform
        # waveform = self.model.synthesize(text, ref_audio=self.ref_audio)
        
        # 2. Save temporary WAV
        temp_wav = output_path.with_suffix('.wav')
        # torchaudio.save(str(temp_wav), waveform, 22050)
        
        # Mock behavior for skeleton: just create an empty file
        temp_wav.write_bytes(b"")
        
        # 3. Convert to MP3 via pydub
        # audio = AudioSegment.from_wav(str(temp_wav))
        # audio.export(str(output_path), format="mp3", bitrate="128k")
        output_path.write_bytes(b"") # Mock mp3
        
        # 4. Cleanup
        if temp_wav.exists():
            temp_wav.unlink()


def run():
    AUDIO_OUT_DIR.mkdir(parents=True, exist_ok=True)
    
    if not INPUT_JSONL.exists():
        logger.error(f"Input nodes not found: {INPUT_JSONL}")
        return

    try:
        synth = OmniVoiceSynthesizer()
    except Exception as e:
        logger.warning(e)
        logger.warning("Skipping audio generation.")
        return

    # Read nodes to process
    with open(INPUT_JSONL, "r", encoding="utf-8") as f:
        nodes = [json.loads(line) for line in f]

    count = 0
    # Process batch
    for node in tqdm(nodes[:100], desc="Generating Audio"):  # Limit to 100 for testing
        text = node.get("name")
        if not text:
            continue
            
        node_id = node["id"]
        out_mp3 = AUDIO_OUT_DIR / f"{node_id}.mp3"
        
        if not out_mp3.exists():
            try:
                synth.synthesize(text, out_mp3)
                count += 1
            except Exception as e:
                logger.error(f"Failed to synthesize audio for {text}: {e}")

    logger.success(f"Generated {count} audio files -> {AUDIO_OUT_DIR}")


if __name__ == "__main__":
    from dotenv import load_dotenv
    load_dotenv()
    run()
