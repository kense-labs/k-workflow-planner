namespace workflow_planner;

import std;
import .internal.workflow_planner_core;

struct StagePlan {
    ok:          bool = false,
    rc:          i64  = 0,
    stage_count: i64  = 0,
    job_count:   i64  = 0,
}

inline fn planner_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_job_count"; }
    if rc == 2 { return "cyclic_or_missing_job_dependency"; }
    return "unknown_error";
}

inline fn plan_stages(n: i64, needs: const i64[:]) -> StagePlan {
    if n <= 0 || n > 8 || needs.len < n {
        return StagePlan { ok: false, rc: 1, .. };
    }
    var max_stage: i64 = 0;
    for i in 0..n {
        let d = workflow_planner_core::chain_depth(needs, n, i);
        if d < 0 {
            return StagePlan { ok: false, rc: 2, .. };
        }
        if d > max_stage { max_stage = d; }
    }
    return StagePlan { ok: true, rc: 0, stage_count: max_stage, job_count: n };
}
