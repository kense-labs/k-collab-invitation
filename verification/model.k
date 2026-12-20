import std;
import collab_invitation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sts:  const i64[4] = [0, 1, 2, 0];
    let nows: const i64[4] = [50, 100, 101, 200];
    for si in 0..4 {
        for ni in 0..4 {
            var inv = collab_invitation::Invite { status: sts[si], expires_at: 100 };
            let exp = sts[si] == 0 && nows[ni] <= 100;
            let r = collab_invitation::accept_invite(inv, nows[ni]);
            let post = if exp { r.rc == 0 && inv.status == 1 } else { r.rc > 0 && inv.status == sts[si] };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
