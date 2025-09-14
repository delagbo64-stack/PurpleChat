After you paste google-services.json into android/app/, ensure:
1) android/app/build.gradle has apply plugin: 'com.google.gms.google-services' at the bottom.
2) android/build.gradle includes classpath 'com.google.gms:google-services:4.3.15' in dependencies.
3) Add required permissions in AndroidManifest.xml (INTERNET, RECORD_AUDIO, CAMERA).
4) For Agora, follow Flutter Agora docs and add your App ID where indicated.
