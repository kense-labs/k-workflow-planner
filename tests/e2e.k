import std;
import workflow_planner from "..";

fn main() {
    let chain: i64[3] = [-1, 0, 1];
    let p = workflow_planner::plan_stages(3, chain[..]);
    assert(p.ok && p.stage_count == 3 && p.job_count == 3);

    let cyc: i64[3] = [1, 0, -1];
    let e = workflow_planner::plan_stages(3, cyc[..]);
    assert(!e.ok && e.rc == 2);
    assert(workflow_planner::planner_diagnostic(e.rc) == "cyclic_or_missing_job_dependency");
    assert(workflow_planner::planner_diagnostic(99) == "unknown_error");
    let e1 = workflow_planner::plan_stages(0, chain[..]);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
