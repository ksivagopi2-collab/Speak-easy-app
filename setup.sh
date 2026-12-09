#!/usr/bin/env bash
# One-time setup: installs packages, creates the Android project, adds manifest entries.
set -e
cd "$(dirname "$0")"
npm install
if [ ! -d android ]; then npx cap add android; fi
M=android/app/src/main/AndroidManifest.xml
if ! grep -q "RecognitionService" "$M"; then
  python3 - "$M" <<'PY'
import sys
p=sys.argv[1]
s=open(p).read()
add='''    <queries>
        <intent><action android:name="android.speech.RecognitionService" /></intent>
        <intent><action android:name="android.intent.action.TTS_SERVICE" /></intent>
    </queries>
    <uses-permission android:name="android.permission.RECORD_AUDIO" />
'''
s=s.replace('<application',add+'    <application',1)
open(p,'w').write(s)
PY
fi
npx capacitor-assets generate --android
npx cap sync android
echo
echo "Done. Next: open the android folder in Android Studio (npx cap open android) and build the APK."
