# OP Assistant - Development Guide

## Quick Start

### Prerequisites:
- Android Studio (installed)
- Python 3.10+ (for backend)
- OnePlus device/emulator

### Setup:

1. **Android App**:
   ```bash
   cd OP-Assistant
   ./gradlew build
   ./gradlew installDebug
   ```

2. **Backend Server**:
   ```bash
   cd backend
   python ai_engine.py
   ```

3. **Test**:
   - Long-press power button on device
   - Say "Hey OP" or speak a command
   - Backend should process and respond

## Project Phases

### Phase 1: ✅ Android Framework (CURRENT)
- [x] VoiceInteractionService registration
- [x] Audio recording from microphone
- [x] Command execution framework
- [x] IPC with backend (TCP sockets)
- [x] Basic AndroidManifest setup
- [ ] Jetpack Compose UI for voice visualization
- [ ] Settings activity

### Phase 2: ⏳ Backend AI Integration
**Timeline**: 1-2 weeks

Tasks:
- [ ] Set up Python backend structure
- [ ] Implement socket server (done in ai_engine.py)
- [ ] Basic intent parsing (rule-based first)
- [ ] Contact/app name extraction
- [ ] Connect Android ↔ Backend
- [ ] Test end-to-end flow

**Commands to implement first**:
- Make phone calls
- Send SMS
- Open apps
- Control brightness/WiFi

### Phase 3: 🔮 Voice Intelligence
**Timeline**: 2-3 weeks

Tasks:
- [ ] Integrate OpenAI Whisper (off-device initially)
  - Replace Android TTS with high-quality results
- [ ] Train custom voice profile
- [ ] Implement local LLM with MLC
  - Use Mistral-7B or similar small model
  - Offload complex reasoning to backend
- [ ] Add Named Entity Recognition (NER)
  - Extract contacts, apps, locations accurately
- [ ] Implement confidence scoring
  - Don't execute action if confidence < threshold

**New capabilities**:
- Understanding context ("Call mom" knows mom's number)
- Handling typos/accents
- Multi-step commands
- Natural language variations

### Phase 4: 🚀 OxygenOS Integration
**Timeline**: 1-2 weeks

Tasks:
- [ ] Plus Key trigger support
  - Detect hardware button press
  - Requires OxygenOS SDK integration
- [ ] System-level permissions
  - Seamless deep integration
  - Control system services
- [ ] UI polish with Jetpack Compose
  - Match OxygenOS design language
  - Custom animations
  - Voice waveform visualization
- [ ] Ambient computing
  - Contextual responses
  - Location-aware commands

## Architecture Deep Dive

```
User Says: "Call mom"
     ↓
[Android App]
  - AudioRecord captures audio (16kHz PCM)
  - Sends audio bytes to Backend
     ↓
[Python Backend]
  - Whisper transcribes: "Call mom"
  - LLM understands: intent=CALL, entity=MOM
  - Contacts DB: MOM → +1234567890
  - Returns: {action: "make_call", number: "+1234567890"}
     ↓
[Android App]
  - Executes Intent.ACTION_CALL
  - TTS says "Calling mom"
  - Phone rings
```

## Key Files

### Android:
- `OPVoiceInteractionService.kt` - Main service hook
- `OPVoiceInteractionSessionService.kt` - Session manager
- `VoiceProcessor.kt` - Audio I/O
- `CommandExecutor.kt` - Phone actions
- `BackendConnector.kt` - IPC

### Backend:
- `ai_engine.py` - Server + intent processing
- `requirements.txt` - Python dependencies

## Common Issues & Solutions

### 1. Service Not Activating
**Problem**: Power button long-press doesn't trigger OP
**Solution**:
- Check AndroidManifest permissions
- Verify `BIND_VOICE_INTERACTION` permission
- Enable Developer Options on device
- Set OP as default voice assistant in Settings

### 2. Backend Connection Failed
**Problem**: "Sorry, I couldn't process your request"
**Solution**:
- Is backend.py running? `python ai_engine.py`
- Is port 8765 open? `netstat -an | grep 8765`
- On emulator, use `10.0.2.2` instead of `localhost`
- Check Android Logcat for connection errors

### 3. Audio Not Recording
**Problem**: No microphone input
**Solution**:
- Check `android.permission.RECORD_AUDIO` in manifest
- Grant microphone permission on device
- Test with Android's built-in SpeechRecognition first

### 4. Command Not Executing
**Problem**: Backend responds but action doesn't happen
**Solution**:
- Check required permissions in manifest
- Verify action type is supported in `CommandExecutor`
- Use logcat to see error: `adb logcat | grep OPCommand`

## Testing Checklist

```
[ ] Service registers as default assistant
[ ] Power button triggers voice UI
[ ] Audio is recorded (check file size grows)
[ ] Backend receives audio data
[ ] Backend responds with action JSON
[ ] Action executes (call placed, SMS sent, etc.)
[ ] TTS response is spoken
[ ] Continues listening for next command
```

## Debugging Commands

```bash
# View Android logs
adb logcat | grep "OP"

# Test backend socket connection
nc -zv localhost 8765

# Monitor backend
python ai_engine.py  # See debug output

# Check permissions on device
adb shell dumpsys package com.oneplus.op | grep PERMISSION

# Install APK
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

## Next Steps After Phase 1

1. **Create Voice UI** (Jetpack Compose)
   - Animated waveform
   - Recognized text display
   - Response feedback

2. **Connect Android ↔ Backend**
   - Test IPC communication
   - Verify JSON request/response
   - Add error handling

3. **Integrate Whisper ASR**
   - Start with cloud transcription
   - Move to on-device with onnxruntime
   - Compare accuracy vs latency

4. **Set up Local LLM**
   - Download Mistral-7B
   - Quantize to 4-bit (2GB model size)
   - Test inference time

5. **Optimize for OnePlus**
   - Profile CPU/RAM usage
   - Ensure fast response time (<1 second)
   - Battery optimization

## Resources

- [Android VoiceInteractionService](https://developer.android.com/reference/android/service/voice/VoiceInteractionService)
- [OpenAI Whisper](https://github.com/openai/whisper)
- [MLC LLM](https://github.com/mlc-ai/mlc-llm)
- [OxygenOS Documentation](https://www.oneplus.com)
- [Jetpack Compose](https://developer.android.com/jetpack/compose)

## Contact & Support

For questions or contributions, reach out to the development team.
