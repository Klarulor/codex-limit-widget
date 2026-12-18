# Privacy

Limit Widget Local has no project-operated server or analytics service. The standalone sign-in flow launches the official OpenAI device authorization page in your system browser and runs the official App Server on your device. Authentication and usage requests go to OpenAI. The local process uses app-private storage for its session, and the widget keeps a local usage snapshot to render the display. App backup is disabled. Clearing app data removes the local session and settings; that does not necessarily revoke server-side sessions. Only use an account and workspace you are authorized to use.

Optional server snapshot mode contacts the HTTPS URL you specify and uses a separate widget bearer token, not your Codex sign-in token. Choose a server you control and don't share real snapshots, tokens, auth files or device codes in issue reports. Rendered data is visible to anyone who can see your home screen.
