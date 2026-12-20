import std;
import workflow_planner from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n0 in -1..2 {
        for n1 in -1..3 {
            for n2 in -1..2 {
                // 3 jobs: needs = [n0, n1, n2]
                let needs: i64[3] = [n0, n1, n2];
                // Check cycle / invalid independently
                let cyc = n0 == 0 || n1 == 1 || n2 == 2 || (n0 == 1 && n1 == 0) || (n1 == 2 && n2 == 1) || (n0 == 1 && n1 == 2 && n2 == 0);
                let exp = !cyc;
                var want_s: i64 = 1;
                if exp {
                    for i in 0..3 {
                        var c = i;
                        var d: i64 = 1;
                        while needs[c] >= 0 { c = needs[c]; d += 1; }
                        if d > want_s { want_s = d; }
                    }
                }
                let r = workflow_planner::plan_stages(3, needs[..]);
                let post = if exp { r.rc == 0 && r.stage_count == want_s && r.job_count == 3 } else { r.rc == 2 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
