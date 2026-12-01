# WHISPER anonymity and security architecture

## Public anonymity is not absolute untraceability

**Public anonymity** means other users are not shown a person's legal name, email, phone number, private account identifier, device information, or IP address. Public post APIs must return a deliberately limited projection.

**Absolute technical untraceability cannot be promised.** Firebase and other infrastructure providers may process IP addresses, device/network metadata, authentication identifiers, abuse signals, and operational logs. Legal obligations, security investigations, compromised devices, screenshots, writing style, and voluntary disclosure can also identify someone. Be transparent in the privacy notice and minimize retention/access.

## Suggested identity separation

1. Firebase anonymous Authentication creates an internal UID after the user chooses an account-backed action; browsing can remain guest-first.
2. Store private account mapping in `privateUsers/{uid}` with owner-only access.
3. Store only a generated public alias and safe public fields in `users/{uid}`.
4. Keep `authorUid` out of public feed response objects. Resolve author aliases server-side.
5. Do not write email, phone, IP, device IDs, auth tokens, or raw moderation metadata into public documents.
6. Apply Firebase App Check and abuse/rate limits to callable/HTTP functions. App Check is an additional signal, not a replacement for auth or authorization.

## Moderation pipeline (not active in Phase 1)

`client submit → authenticated function → schema/ownership/rate validation → private pending record → text/image moderation → approved | rejected | human review → public-safe projection`

- New posts, comments, polls, and images must remain private/pending until the trusted service approves them.
- Image uploads go to a private quarantine path. Validate MIME type, file size, decode the image, scan it, then copy approved assets to a read-only public path.
- AI moderation can be wrong. Provide appeal/human review, versioned policy, explainable labels, and audit logs.
- Never let clients set `status=approved`, write moderation decisions, or access moderation queues.
- Reports must be rate-limited, private, triaged, and protected against retaliation/doxxing.

## Admin authorization

Use custom claims set only by a trusted administrative process. Every privileged Cloud Function must independently verify:
- Firebase ID token and expected auth state.
- App Check token where required.
- `admin == true` custom claim and least-privilege role.
- Ownership and target state.
- Validated input, rate limits, idempotency, and abuse controls.
- Audit log write for every administrative action.

Firebase Admin SDK bypasses Firestore rules. Rules alone do not secure Cloud Functions.

## Client data handling

Avoid logging private identifiers or content. Use HTTPS, restrictive Storage rules, short-lived signed access where appropriate, secure secret management, dependency updates, and documented deletion/retention policies. Do not embed service-account keys or privileged secrets in the Flutter app.
