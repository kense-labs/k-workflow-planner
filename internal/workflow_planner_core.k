namespace workflow_planner_core;

import std;

// Returns chain length (1..n) or -1 if cyclic / invalid
inline fn chain_depth(needs: const i64[:], n: i64, start: i64) -> i64 {
    var cur = start;
    var depth: i64 = 1;
    for _ in 0..n {
        let nxt = needs[cur];
        if nxt == -1 { return depth; }
        if nxt < 0 || nxt >= n { return -1; }
        cur = nxt;
        depth += 1;
    }
    return -1;
}
