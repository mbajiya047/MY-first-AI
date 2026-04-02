# OP - AI Voice Assistant for OnePlus/OxygenOS

## Overview
OP is a system-level AI voice assistant for OnePlus devices running OxygenOS. It provides deep integration with the Android/OxygenOS system to control phone functions through voice commands, similar to Bixby or Siri.

## Project Structure

```
OP-Assistant/
├── app/                          # Android application
│   ├── src/main/
│   │   ├── kotlin/com/oneplus/op/
│   │   │   ├── voice/                    # Voice interaction services
│   │   │   │   ├── OPVoiceInteractionService.kt        # Main voice service
│   │   │   │   ├── OPVoiceInteractionSessionService.kt # Session handling
│   │   │   │   ├── OPRecognitionService.kt             # Custom speech recognition
│   │   │   │   ├── VoiceProcessor.kt                   # Audio I/O
│   │   │   │   └── CommandExecutor.kt                  # Phone actions
│   │   │   ├── backend/                 # Backend communication
│   │   │   │   └── BackendConnector.kt  # IPC with AI backend
│   │   │   └── ui/                      # Jetpack Compose UI
│   │   ├── AndroidManifest.xml         # System permissions & service declarations
│   │   └── res/                        # Resources
│   └── build.gradle                    # Dependencies
│
├── backend/                      # Python/Node.js AI Backend (Phase 2)
│   ├── ai_engine.py             # LLM reasoning
│   ├── command_processor.py      # Intent processing
│   ├── voice_handlers.py         # Whisper ASR & TTS handlers
│   └── requirements.txt          # Python dependencies
│
└── README.md                     # This file
```

## Phase 1: Android App & VoiceInteractionService ✅ IN PROGRESS

### What's Included:
1. **OPVoiceInteractionService.kt** - Main service that:
   - Registers with OS as the default voice assistant
   - Handles wake word detection (customizable to "Hey OP")
   - Intercepts power button long-press (requires system permissions)
   - Launches voice sessions for interactions

2. **OPVoiceInteractionSessionService.kt** - Session handler that:
   - Records audio from microphone
   - Prepares audio for Whisper ASR (16kHz PCM 16-bit)
   - Listens for user voice input
   - Displays UI during interaction
   - Sends transcribed text to backend

3. **VoiceProcessor.kt** - Audio I/O:
   - Records audio using Android AudioRecord
   - Plays audio using TextToSpeech (or custom TTS)
   - Format: 16kHz mono PCM (Whisper-compatible)

4. **CommandExecutor.kt** - Phone control:
   - Executes actions like:
     - Making calls (`make_call`)
     - Sending SMS (`send_sms`)
     - Opening apps (`open_app`)
     - Setting alarms (`set_alarm`)
     - Controlling WiFi, Bluetooth, brightness
     - Getting weather, location
   - Extensible for new commands

5. **BackendConnector.kt** - IPC (Inter-Process Communication):
   - Connects to backend AI via TCP sockets (localhost:8765)
   - Sends voice input to backend for reasoning
   - Receives actions and responses
   - Fallback handling if backend is unavailable

6. **AndroidManifest.xml** - System integration:
   - Declares `VoiceInteractionService` for system recognition
   - Requests necessary permissions:
     - `RECORD_AUDIO` - Microphone access
     - `BIND_VOICE_INTERACTION` - Voice service registration
     - `CALL_PHONE`, `SEND_SMS` - Phone functions
     - `ACCESS_FINE_LOCATION`, `READ_CONTACTS`, `READ_CALENDAR` - Data access
     - `WRITE_SETTINGS` - System settings control

## Phase 2: Python/Node.js Backend (TODO)

The backend handles AI reasoning and decision-making:
- **Speech-to-Text**: OpenAI Whisper (Tiny/Base model for on-device)
- **Language Understanding**: LLM using MLC for on-device inference
- **Decision Making**: Intent parsing, parameter extraction, safety checks
- **Communication**: TCP socket listening on port 8765

Expected backend request/response:
```json
// Request (from Android app)
{
  "command": "process_voice_input",
  "user_input": "Call mom",
  "user_profile": "default",
  "context": {
    "location": "home",
    "time": 1234567890
  }
}

// Response (from backend)
{
  "action": "make_call",
  "parameters": {
    "number": "+1234567890"
  },
  "response_text": "Calling your mom",
  "confidence": 0.95
}
```

## Phase 3: Voice Pipeline Integration (TODO)

- Integrate Whisper for high-accuracy speech recognition
- Implement MLC for local LLM inference
- Add ElevenLabs API for natural TTS
- Wake word detection (Porcupine or custom)

## Phase 4: OxygenOS Integration (TODO)

- Plus Key trigger support
- Deep system integration
- Custom animations matching OxygenOS design
- Voice profile training

## Getting Started

### Prerequisites:
- Android Studio (latest)
- Kotlin 1.9+
- Android SDK 34
- OnePlus device or emulator with OxygenOS 14+

### Setup:

1. **Clone/Open this project in Android Studio**

2. **Configure Backend Host** (in BackendConnector.kt):
   ```kotlin
   private const val BACKEND_HOST = "localhost"  // Change to your backend IP
   private const val BACKEND_PORT = 8765
   ```

3. **Build the Android App**:
   ```bash
   ./gradlew build
   ```

4. **Run on Device/Emulator**:
   ```bash
   ./gradlew installDebug
   ```

5. **Set OP as Default Assistant**:
   - Enable Developer Options on device
   - Go to Settings > Apps > Voice Input
   - Select "OP - OnePlus Assistant" as default

6. **Test Voice Activation**:
   - Long-press power button to trigger
   - Or say "Hey OP"

## Current Status

### ✅ Completed:
- Android project structure
- VoiceInteractionService framework
- AudioRecord/TTS integration
- CommandExecutor skeleton for phone control
- BackendConnector IPC framework
- AndroidManifest with proper permissions

### 🔄 In Progress:
- Voice UI using Jetpack Compose
- MainActivity for app settings

### ⏳ Next Steps:
1. Implement VoiceProcessor fully
2. Create Jetpack Compose UI for voice visualization
3. Set up Python backend with Whisper + MLC
4. Integrate Whisper ASR
5. Add MLC LLM reasoning
6. OxygenOS-specific optimizations

## Key Design Decisions

### Architecture:
- **Two-Process Model**: Android app is just the interface; AI reasoning happens in separate backend
  - Reason: Allows flexibility, easier to test, can be distributed
  - IPC: TCP sockets (can be upgraded to gRPC)

### Audio Format:
- **16kHz mono PCM 16-bit** (Whisper standard)
- Recorded from Android AudioRecord
- Ready to send to ASR engine

### Permissions:
- Only essential permissions declared
- `BIND_VOICE_INTERACTION` required for system integration
- Optional permissions for advanced features

## Building for OxygenOS

To be recognized as default assistant on OxygenOS:

1. **System Permissions**: Request `android.permission.BIND_VOICE_INTERACTION`
2. **App Actions** supported:
   - Call, message, search, open apps
   - Settings control
   - Information queries

3. **Plus Key Integration**: Coming in Phase 4
   - Will register for hardware button events
   - Requires OxygenOS SDK integration

## Next Phase: Python Backend

The backend (backend/ folder) will contain:
- `ai_engine.py` - LLM-based command reasoning
- `command_processor.py` - Intent parsing
- `voice_handlers.py` - Whisper ASR + TTS
- Socket server listening on port 8765

Example backend request handler:
```python
user_input = "Call my mother"
# Whisper transcription ✓ (audio → text)
# LLM reasoning: intent=CALL, entity=CONTACT(mother), confidence=0.98
# Response: action=make_call, parameters={'contact_name': 'mother'}
```

## Contributing

Focus areas for contributors:
1. Jetpack Compose UI for voice interaction
2. Backend AI reasoning (Python/Node.js)
3. Whisper ASR integration
4. MLC LLM setup
5. OxygenOS API integration
6. Testing on real OnePlus devices

## License

[Your License Here]

## Support

For questions or issues:
- Check AndroidManifest.xml permissions if service doesn't activate
- Ensure backend is running on correct port
- Check Android Studio Logcat for "OPVoiceInteraction" debug logs
- Test with Android Studio's emulator first before real device
