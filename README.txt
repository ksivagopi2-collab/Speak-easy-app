SPEAK EASY - APK BUILD GUIDE (Tamil)

தேவையானவை (கம்ப்யூட்டர்ல - Windows / Mac / Linux):
1. Node.js 20 அல்லது அதற்கு மேல்  (nodejs.org)
2. Android Studio  (developer.android.com/studio) - இதோட Java, Android SDK தானா வரும்
3. இன்டர்நெட்

படி 1: இந்த ZIP-ஐ Extract பண்ணுங்க. உள்ள இருக்க folder-ல Terminal / Command Prompt திறங்க.

படி 2: ஒரு தடவை மட்டும் செய்யறது:
    bash setup.sh
(Windows-ல Git Bash பயன்படுத்துங்க, அல்லது கீழ இருக்க 3 கமாண்டை ஒண்ணொண்ணா ஓட்டுங்க:
    npm install
    npx cap add android
    npx cap sync android
அப்புறம் android/app/src/main/AndroidManifest.xml-ல <application வரிக்கு முன்னாடி இதை ஒட்டுங்க:
    <queries>
        <intent><action android:name="android.speech.RecognitionService" /></intent>
        <intent><action android:name="android.intent.action.TTS_SERVICE" /></intent>
    </queries>
    <uses-permission android:name="android.permission.RECORD_AUDIO" />
)

படி 3: Android Studio திறக்க:
    npx cap open android
Gradle sync முடியற வரை காத்திருங்க (முதல் தடவை 5-10 நிமிஷம் ஆகலாம்).

படி 4A: சும்மா உங்க ஃபோன்ல டெஸ்ட் பண்ண (key தேவையில்ல):
    Build > Build Bundle(s) / APK(s) > Build APK(s)
    கிடைக்கற app-debug.apk-ஐ ஃபோனுக்கு அனுப்பி Install பண்ணுங்க.

படி 4B: Signed Release APK (key வச்சு):
    Build > Generate Signed Bundle / APK > APK > Next
    Key store path : speak-easy-release.keystore  (தனியா கொடுத்த file)
    Passwords / alias : keystore-info.txt-ல இருக்கு
    release தேர்ந்தெடுத்து Create.
    output: android/app/release/app-release.apk

ஃபோன்ல Install பண்ணும்போது "Install unknown apps" அனுமதி கேட்கும். Allow பண்ணுங்க.

ஆப் முதல் தடவை திறந்ததும் Settings-ல உங்க Anthropic API key-ஐ போடுங்க (console.anthropic.com-ல எடுக்கலாம்).
Claude.ai சந்தா வேற, API key வேற. API-க்கு தனியா பணம் (credit) போடணும்.

இன்டர்நெட்:
- AI Coach, Dictionary, Exercises : இன்டர்நெட் வேணும்
- ஆப் திறக்கறது, Notebook, Progress பாக்கறது : இல்லாமலும் வேலை செய்யும்
- குரல் (பேசுவது) : போன்ல Google Text-to-speech இருந்தா ஆஃப்லைன்ல வேலை செய்யும்
- மைக் (நீங்க பேசுவது) : Google app மூலம், பொதுவா இன்டர்நெட் வேணும்

முக்கியம்: keystore file-ஐ இந்த ZIP-ல போடாதீங்க, தனியா பத்திரமா வைங்க.

GITHUB மூலமா SIGNED APK (கம்ப்யூட்டர் இல்லாம, Update-ம் செய்யலாம்):
1. GitHub-ல Private Repository உருவாக்கி, இந்த ZIP-ல இருக்க எல்லா file-ஐயும் (.github folder உட்பட) Upload பண்ணுங்க.
2. Repo > Settings > Secrets and variables > Actions > New repository secret. 2 secret சேருங்க:
     KEYSTORE_BASE64   = keystore-base64.txt file-ல இருக்க முழு text
     KEYSTORE_PASSWORD = keystore-info.txt-ல இருக்க Store password
3. Actions tab > "Build signed APK" > Run workflow.
4. முடிஞ்சதும் Artifacts-ல "speak-easy-apk" download பண்ணுங்க. உள்ள speak-easy.apk இருக்கும்.

UPDATE பண்ண:
- www/index.html-ஐ மாத்தி GitHub-ல Commit பண்ணுங்க. workflow தானா ஓடும் (அல்லது Run workflow).
- புது APK-ஐ பழைய ஆப்ப Uninstall பண்ணாமலே மேல Install பண்ணலாம். Notebook, Progress, API key அப்படியே இருக்கும்.
- காரணம்: ஒவ்வொரு தடவையும் அதே key-ல signature போடுது, versionCode தானா ஏறுது.
- ஒரே ஒரு விதிவிலக்கு: முன்னாடி debug APK install பண்ணியிருந்தா, அதை ஒரு தடவை மட்டும் Uninstall பண்ணிட்டு இந்த signed APK-ஐப் போடுங்க.

keystore file-ஐயும் keystore-base64.txt-ஐயும் Repo-ல Upload பண்ணாதீங்க.
