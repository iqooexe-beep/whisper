# Firestore data model (future phases)

All IDs below are illustrative. Do not copy sample private values into production.

## `users/{uid}` — public-safe profile
Fields: `alias` (string), `bio` (string, optional), `createdAt` (timestamp).
Only non-identifying public fields belong here. Never store email, phone, IP, device identifiers, or auth tokens in a public-readable document.

## `privateUsers/{uid}` — private identity mapping
Fields: `createdAt`, `accountState`, optional provider metadata and consent records. Owner-only access. Backend-only fields should be inaccessible to clients. Anonymous Firebase Auth UID is a pseudonymous identifier, not proof of absolute anonymity.

## `posts/{postId}` — post lifecycle
Fields: `authorUid` (private operational reference; do not expose it through public post DTOs), `authorAlias`, `body`, `kind`, `category`, `status` (`pending|approved|rejected|review`), `createdAt`, `updatedAt`, `mediaPath`, `pollId`, `moderation` (server-only result). Public feed queries return only approved posts and a safe projection without `authorUid`.

## `comments/{commentId}`
Fields: `postId`, `authorUid`, `authorAlias`, `body`, `status`, `createdAt`. Public reads only after approval; safe projections omit private references.

## `reactions/{reactionId}`
Fields: `uid`, `postId`, `type`, `createdAt`. Prefer deterministic IDs per user/post/type to prevent duplicate reactions. Public aggregation should be server-computed.

## `polls/{pollId}`
Fields: `postId`, `question`, `options` (bounded array), `status`, `createdAt`, `closesAt`, server-maintained aggregate counts. Individual votes should be private (e.g. `pollVotes/{pollId}/votes/{uid}`) and never exposed as a public identity list.

## `reports/{reportId}`
Fields: `reporterUid`, `targetType`, `targetId`, `reason`, `details`, `createdAt`, `status`. Reporter and admins only. Rate-limit via backend.

## `moderationQueue/{itemId}`
Fields: `targetType`, `targetId`, `submittedBy`, `createdAt`, `pipelineState`, `modelVersion`, `riskLabels`, `decision`, `reviewerUid`. Admin/service only. Never client-readable.

## `notifications/{uid}/items/{itemId}`
Fields: `type`, `title`, `body`, `targetId`, `createdAt`, `readAt`. Only recipient can read; trusted backend writes.

## `adminLogs/{logId}`
Fields: `adminUid`, `action`, `targetType`, `targetId`, `reason`, `createdAt`, `requestId`. Admin-only reads; backend-only writes. Immutable audit trail.

### Critical implementation notes
- Public feed endpoints should use a safe response DTO and never serialize `authorUid`, private user references, moderation notes, reporter identity, or internal document paths.
- Firestore rules are not filters. Queries must satisfy the rules' constraints.
- Cloud Functions using Admin SDK bypass rules. Every privileged function must verify Firebase Auth, App Check, role/claims, ownership, input schema, rate limits, and audit requirements itself.
- Use server timestamps, not client-provided timestamps, in trusted write functions.
