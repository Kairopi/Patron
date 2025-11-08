# Google Cloud Text-to-Speech Implementation Guide
## Chirp 3 HD Voices for KAI Assistant

---

## Why Chirp 3 HD Voices?

**Chirp 3** is Google's latest generation of conversational AI voices, specifically designed for:
- ✅ **Conversational agents** (perfect for KAI!)
- ✅ **Natural, human-like speech**
- ✅ **Low latency** (< 500ms)
- ✅ **Streaming support** (real-time audio)
- ✅ **75x cheaper** than ElevenLabs ($12 vs $900/month)

**Voice Quality**: Indistinguishable from premium services for most users

---

## Quick Setup (5 Minutes)

### 1. Enable API

```bash
gcloud services enable texttospeech.googleapis.com --project=patron-477615
```

### 2. Grant Permissions

```bash
# API service needs TTS access
gcloud projects add-iam-policy-binding patron-477615 \
  --member="serviceAccount:patron-api@patron-477615.iam.gserviceaccount.com" \
  --role="roles/cloudtexttospeech.user"
```

### 3. Install Client Library

```bash
pip install google-cloud-texttospeech
```

---

## Implementation

### Basic Usage

```python
from google.cloud import texttospeech

# Initialize client (uses service account automatically)
client = texttospeech.TextToSpeechClient()

def kai_speak(text: str) -> bytes:
    """
    Convert KAI's text response to speech using Chirp 3 HD.
    
    Args:
        text: KAI's response text
        
    Returns:
        bytes: MP3 audio data
    """
    # Configure input
    synthesis_input = texttospeech.SynthesisInput(text=text)
    
    # Select Chirp 3 HD voice
    voice = texttospeech.VoiceSelectionParams(
        language_code="en-US",
        name="en-US-Chirp3-HD-F",  # Female voice
        # Alternative: "en-US-Chirp3-HD-M" for male
    )
    
    # Configure audio output
    audio_config = texttospeech.AudioConfig(
        audio_encoding=texttospeech.AudioEncoding.MP3,
        speaking_rate=1.0,  # Normal speed (0.25 to 4.0)
        pitch=0.0,  # Natural pitch (-20.0 to 20.0)
        volume_gain_db=0.0,  # Volume (0 = normal)
        effects_profile_id=["headphone-class-device"]  # Optimize for headphones
    )
    
    # Generate speech
    response = client.synthesize_speech(
        input=synthesis_input,
        voice=voice,
        audio_config=audio_config
    )
    
    return response.audio_content  # MP3 bytes
```

### FastAPI Endpoint

```python
from fastapi import FastAPI
from fastapi.responses import StreamingResponse
import io

app = FastAPI()

@app.post("/api/kai/speak")
async def kai_speak_endpoint(text: str):
    """
    Convert text to speech and return audio stream.
    """
    audio_bytes = kai_speak(text)
    
    return StreamingResponse(
        io.BytesIO(audio_bytes),
        media_type="audio/mpeg",
        headers={
            "Content-Disposition": "inline; filename=kai_response.mp3"
        }
    )
```

### Frontend Integration

```typescript
// React component for KAI voice
async function playKAIResponse(text: string) {
  // Call API
  const response = await fetch('/api/kai/speak', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ text })
  });
  
  // Get audio blob
  const audioBlob = await response.blob();
  const audioUrl = URL.createObjectURL(audioBlob);
  
  // Play audio
  const audio = new Audio(audioUrl);
  audio.play();
  
  // Cleanup
  audio.onended = () => URL.revokeObjectURL(audioUrl);
}

// Usage
playKAIResponse("Your deal with Nike is ready for review!");
```

---

## Advanced Features

### 1. Streaming Audio (Real-time)

```python
def kai_speak_streaming(text: str):
    """
    Stream audio in real-time for faster perceived latency.
    """
    # Split text into chunks
    chunks = text.split('. ')
    
    for chunk in chunks:
        if not chunk.strip():
            continue
            
        synthesis_input = texttospeech.SynthesisInput(text=chunk + '.')
        
        response = client.synthesize_speech(
            input=synthesis_input,
            voice=voice,
            audio_config=audio_config
        )
        
        yield response.audio_content
```

### 2. SSML for Advanced Control

```python
def kai_speak_with_emotion(text: str, emotion: str = "neutral"):
    """
    Use SSML for emotional speech.
    """
    # SSML markup
    ssml = f"""
    <speak>
        <prosody rate="medium" pitch="0st">
            {text}
        </prosody>
    </speak>
    """
    
    synthesis_input = texttospeech.SynthesisInput(ssml=ssml)
    
    response = client.synthesize_speech(
        input=synthesis_input,
        voice=voice,
        audio_config=audio_config
    )
    
    return response.audio_content
```

### 3. Caching for Common Phrases

```python
from functools import lru_cache

@lru_cache(maxsize=100)
def kai_speak_cached(text: str) -> bytes:
    """
    Cache common KAI responses to reduce API calls.
    """
    return kai_speak(text)

# Common phrases are cached
audio1 = kai_speak_cached("Your deal is ready for review")  # API call
audio2 = kai_speak_cached("Your deal is ready for review")  # From cache!
```

---

## Available Voices

### Chirp 3 HD Voices (Recommended)

| Voice Name | Gender | Description |
|------------|--------|-------------|
| en-US-Chirp3-HD-F | Female | Natural, conversational female voice |
| en-US-Chirp3-HD-M | Male | Natural, conversational male voice |

### Neural2 Voices (Alternative)

| Voice Name | Gender | Description |
|------------|--------|-------------|
| en-US-Neural2-A | Male | Professional, clear |
| en-US-Neural2-C | Female | Warm, friendly |
| en-US-Neural2-D | Male | Deep, authoritative |
| en-US-Neural2-E | Female | Young, energetic |
| en-US-Neural2-F | Female | Calm, soothing |
| en-US-Neural2-G | Female | Professional |
| en-US-Neural2-H | Female | Conversational |
| en-US-Neural2-I | Male | Casual, friendly |
| en-US-Neural2-J | Male | Confident, clear |

**Try them all**: https://cloud.google.com/text-to-speech/docs/voices

---

## Performance Optimization

### 1. Async Processing

```python
import asyncio
from google.cloud import texttospeech_v1 as texttospeech

async def kai_speak_async(text: str) -> bytes:
    """
    Async version for better performance.
    """
    client = texttospeech.TextToSpeechAsyncClient()
    
    synthesis_input = texttospeech.SynthesisInput(text=text)
    voice = texttospeech.VoiceSelectionParams(
        language_code="en-US",
        name="en-US-Chirp3-HD-F"
    )
    audio_config = texttospeech.AudioConfig(
        audio_encoding=texttospeech.AudioEncoding.MP3
    )
    
    response = await client.synthesize_speech(
        input=synthesis_input,
        voice=voice,
        audio_config=audio_config
    )
    
    return response.audio_content
```

### 2. Batch Processing

```python
async def kai_speak_batch(texts: list[str]) -> list[bytes]:
    """
    Process multiple texts in parallel.
    """
    tasks = [kai_speak_async(text) for text in texts]
    return await asyncio.gather(*tasks)
```

---

## Cost Optimization

### Pricing

- **Standard voices**: $4 per 1 million characters
- **Neural2 voices**: $16 per 1 million characters
- **Chirp 3 HD voices**: $16 per 1 million characters

### Cost Calculation

```python
# Average KAI response: 50 characters
# 1000 users × 10 queries/day × 50 chars = 500,000 chars/day
# 500,000 × 30 days = 15M chars/month
# 15M chars × $16/1M = $240/month

# With caching (50% hit rate):
# 7.5M chars × $16/1M = $120/month

# With shorter responses (30 chars avg):
# 9M chars × $16/1M = $144/month
```

### Optimization Tips

1. **Cache common responses** (50% savings)
2. **Keep responses concise** (30-50 chars)
3. **Use standard voices for non-critical** (75% cheaper)
4. **Implement rate limiting** per user

---

## Testing

### Local Testing

```python
# test_kai_voice.py
from kai_voice import kai_speak

def test_kai_voice():
    text = "Your deal with Nike is ready for review!"
    audio = kai_speak(text)
    
    # Save to file for testing
    with open("test_output.mp3", "wb") as f:
        f.write(audio)
    
    print(f"Generated {len(audio)} bytes of audio")
    print("Play test_output.mp3 to hear KAI's voice!")

if __name__ == "__main__":
    test_kai_voice()
```

### Voice Comparison Script

```python
def compare_voices():
    """
    Generate samples with different voices for comparison.
    """
    text = "Your deal with Nike is ready for review!"
    
    voices = [
        "en-US-Chirp3-HD-F",
        "en-US-Chirp3-HD-M",
        "en-US-Neural2-F",
        "en-US-Neural2-J"
    ]
    
    for voice_name in voices:
        voice = texttospeech.VoiceSelectionParams(
            language_code="en-US",
            name=voice_name
        )
        
        response = client.synthesize_speech(
            input=texttospeech.SynthesisInput(text=text),
            voice=voice,
            audio_config=audio_config
        )
        
        filename = f"sample_{voice_name}.mp3"
        with open(filename, "wb") as f:
            f.write(response.audio_content)
        
        print(f"Generated {filename}")
```

---

## Error Handling

```python
from google.api_core import exceptions

def kai_speak_safe(text: str) -> bytes:
    """
    Speak with proper error handling.
    """
    try:
        return kai_speak(text)
    except exceptions.InvalidArgument as e:
        # Invalid input (e.g., unsupported characters)
        print(f"Invalid input: {e}")
        return kai_speak("Sorry, I couldn't process that.")
    except exceptions.ResourceExhausted as e:
        # Quota exceeded
        print(f"Quota exceeded: {e}")
        return kai_speak("I'm experiencing high demand. Please try again.")
    except Exception as e:
        # Other errors
        print(f"TTS error: {e}")
        return kai_speak("Sorry, I encountered an error.")
```

---

## Monitoring

### Log TTS Usage

```python
import logging
from google.cloud import logging as cloud_logging

logging_client = cloud_logging.Client()
logger = logging_client.logger('kai-tts')

def kai_speak_with_logging(text: str) -> bytes:
    """
    Speak with usage logging.
    """
    start_time = time.time()
    
    audio = kai_speak(text)
    
    duration = time.time() - start_time
    
    logger.log_struct({
        "event": "tts_request",
        "text_length": len(text),
        "audio_size": len(audio),
        "duration_ms": duration * 1000,
        "voice": "en-US-Chirp3-HD-F"
    })
    
    return audio
```

---

## Production Checklist

- [ ] Enable Text-to-Speech API
- [ ] Grant service account permissions
- [ ] Install client library
- [ ] Implement caching for common phrases
- [ ] Add error handling
- [ ] Set up monitoring
- [ ] Test all voices
- [ ] Implement rate limiting
- [ ] Add usage logging
- [ ] Test on different devices (mobile, desktop, headphones)

---

## Quick Start Commands

```bash
# Enable API
gcloud services enable texttospeech.googleapis.com

# Test from command line
curl -X POST \
  -H "Authorization: Bearer $(gcloud auth print-access-token)" \
  -H "Content-Type: application/json" \
  -d '{
    "input": {"text": "Hello from KAI!"},
    "voice": {"languageCode": "en-US", "name": "en-US-Chirp3-HD-F"},
    "audioConfig": {"audioEncoding": "MP3"}
  }' \
  "https://texttospeech.googleapis.com/v1/text:synthesize" \
  | jq -r '.audioContent' | base64 -d > output.mp3

# Play the result
# Windows: start output.mp3
# Mac: open output.mp3
# Linux: xdg-open output.mp3
```

---

## Resources

- **Documentation**: https://cloud.google.com/text-to-speech/docs
- **Voice Samples**: https://cloud.google.com/text-to-speech/docs/voices
- **Pricing**: https://cloud.google.com/text-to-speech/pricing
- **Python Client**: https://googleapis.dev/python/texttospeech/latest/

---

**Ready to implement? KAI will sound amazing with Chirp 3 HD voices!** 🎤✨
