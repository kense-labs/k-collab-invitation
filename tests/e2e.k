import std;
import collab_invitation from "..";

fn main() {
    var inv = collab_invitation::Invite { status: 0, expires_at: 100 };
    let r = collab_invitation::accept_invite(inv, 100);
    assert(r.ok && r.status == 1 && inv.status == 1);

    let again = collab_invitation::accept_invite(inv, 100);
    assert(!again.ok && again.rc == 1);
    assert(collab_invitation::invitation_diagnostic(again.rc) == "invite_not_pending");

    var exp_inv = collab_invitation::Invite { status: 0, expires_at: 50 };
    let b2 = collab_invitation::accept_invite(exp_inv, 100);
    assert(!b2.ok && b2.rc == 2);
    assert(collab_invitation::invitation_diagnostic(0) == "ok");
    assert(collab_invitation::invitation_diagnostic(2) == "invite_expired");
    print("E2E OK");
}
