import std;
import collab_invitation from "..";

fn main() {
    var inv = collab_invitation::Invite { status: 0, expires_at: 100 };
    let r = collab_invitation::accept_invite(inv, 100);
    assert(r.ok && r.status == 1 && inv.status == 1);

    let again = collab_invitation::accept_invite(inv, 100);
    assert(!again.ok && again.rc == 1);
    assert(collab_invitation::invitation_diagnostic(again.rc) == "invite_not_pending");
    print("E2E OK");
}
