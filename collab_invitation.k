namespace collab_invitation;

import std;
import .internal.collab_invitation_core;

struct Invite {
    status:     i64 = 0, // 0=PENDING, 1=ACCEPTED, 2=REVOKED
    expires_at: i64 = 100,
}

struct InviteOutcome {
    ok:     bool = false,
    rc:     i64  = 0,
    status: i64  = 0,
}

inline fn invitation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invite_not_pending"; }
    return "invite_expired";
}

inline fn accept_invite(inv: Invite&, now_ts: i64) -> InviteOutcome {
    if !collab_invitation_core::is_pending(inv.status) {
        return InviteOutcome { ok: false, rc: 1, status: inv.status };
    }
    if now_ts > inv.expires_at {
        return InviteOutcome { ok: false, rc: 2, status: inv.status };
    }
    inv.status = 1;
    return InviteOutcome { ok: true, rc: 0, status: 1 };
}
