# GitHub from Android: quick path

1. Download the project ZIP and extract it with your Android file manager.
2. In GitHub, create a repository. Upload the files inside the extracted project folder to the repository root.
3. Confirm the `.github/workflows/build-apk.yml` path exists in the repository.
4. Commit to `main`, or open Actions and manually run **WHISPER Android APK**.
5. Open the successful run and download the `whisper-android-release` artifact.
6. Extract the artifact ZIP and install `app-release.apk`.

If the GitHub app's upload flow hides dot-folders, use github.com in Chrome with **Desktop site** enabled to add the workflow file. Keep the folder hierarchy exactly as shown in the README.
