# Auth and roles

## Roles

| Role | Can |
|---|---|
| **limited** | Open reports set to "everyone"; sees summaries only: no person-level rows, names, record ids, companies or CSV downloads |
| **viewer** | Open reports set to viewer or everyone |
| **editor** | Viewer plus actions: uploads (marketing pipeline), field notes, rebuilding snapshots where allowed |
| **admin** | Everything: users, roles, report access, menus, uploaded data editor, system and security pages |

Role order for comparisons: limited < viewer < editor < admin. Store the role
on a `profiles` table keyed by the auth user id, with `active` boolean.

## Sign-in and session

1. The sign-in form posts to `/api/auth/login`.
2. The server signs in with the auth provider (email and password, or SSO).
3. On success, and only if the profile exists and is active, the server issues
   its **own** session cookie:
   - payload: user id, role, issued-at, expiry (8 hours), session version;
   - signature: HMAC-SHA256 with `DASHBOARD_SESSION_SECRET` (32+ random bytes);
   - cookie flags: `HttpOnly`, `Secure`, `SameSite=Lax`, `Path=/`.
4. Every server entry point calls `getCurrentProfile()`, which verifies the
   signature and expiry, loads the profile (cache briefly), and refuses
   inactive users.
5. Sign-out clears the cookie and records the event.

Why a separate cookie: role checks become a cheap signature check in the
proxy, independent of the auth provider's token format, and "revoke all
sessions" is a single stamp (sessions issued before it are refused).

```ts
// lib/session-token.ts (sketch, Web Crypto so it runs in edge and node)
const enc = new TextEncoder();
export async function sign(payload: object, secret: string) {
  const body = btoa(JSON.stringify(payload)).replace(/=+$/, "");
  const key = await crypto.subtle.importKey("raw", enc.encode(secret),
    { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  const sig = await crypto.subtle.sign("HMAC", key, enc.encode(body));
  return `${body}.${b64url(new Uint8Array(sig))}`;
}
// verify: recompute, compare in constant time, then check exp and the
// revoke-all stamp.
```

## Helpers

- `getCurrentProfile()`: profile or null; records invalid cookies,
  unauthenticated API calls and (at most hourly) session use.
- `requireRole(min)`: throws or returns the profile.
- `accessDenied()`: returns `{ status: 403 }` **and** records the refusal so
  the security monitor sees it. Every route that refuses on role uses it.
- `canViewReport(role, reportId)`: reads the report access setting (see
  `report-access-and-menus.md`).

## Limited-role stripping

Build a `summaryOnly(data)` per report that removes names, emails, record ids
and company names from the response **on the server**. The page hides
drill-downs and CSV buttons for limited users, but the server strip is what
protects the data.

## Admin users page

- Create user (auth provider + profile), change role, reset password,
  deactivate, reactivate.
- **Delete user** (permanent): type the email to confirm. Refused for
  yourself and for the last active admin. Order: deactivate profile (sessions
  refused at once), delete the auth user, keep the activity and security rows
  (record `user_deleted`).
- Every change writes an activity log row (who, what, old and new values).
- A change to admin role raises a critical security alert.

## Sign-in protection

- Rate limit per IP (for example 5 failures in 15 minutes blocks for 15
  minutes), recorded as "sign-in blocked".
- Failed sign-ins per account across IPs raise a warning.
- Never store passwords, tokens or cookie values in logs or events.
