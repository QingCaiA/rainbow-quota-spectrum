"""Finite diagnostics for the two deletion tests. Not used by Lean."""
from fractions import Fraction
from itertools import combinations
import argparse
import json
from pathlib import Path


def pair(x, y):
    return min(x, y), max(x, y)


def decorated(q, edges, arms):
    edges = {pair(x, y) for x, y in edges}
    n = q
    for i, lengths in enumerate(arms):
        for length in lengths:
            last = i
            for _ in range(length):
                edges.update({(last, n), (last, n + 1), (n, n + 1)})
                last = n + 1
                n += 2
    return n, sorted(edges)


def analyze(n, edges):
    adj = [set() for _ in range(n)]
    for x, y in edges:
        if not 0 <= x < y < n:
            raise ValueError("Need simple edges with 0 <= x < y < n")
        adj[x].add(y)
        adj[y].add(x)
    tri = [(x, y) for x, y in edges if adj[x] & adj[y]]
    hubs = set()
    for x in range(n):
        pages = [{y, z} for y, z in combinations(adj[x], 2) if y in adj[z]]
        if pages and not set.intersection(*pages):
            hubs.add(x)
    history = []
    while True:
        active = [(x, y) for x, y in tri if x in hubs and y in hubs]
        count = [0]*n
        for x, y in active:
            count[x] += 1
            count[y] += 1
        induced = sum(x in hubs and y in hubs for x, y in edges)
        history.append([len(hubs), len(active), induced])
        smaller = {x for x in hubs if count[x] >= 2}
        if hubs == smaller or not smaller:
            return history
        hubs = smaller


def witness(d):
    if d < 4:
        raise ValueError("d must be at least four")
    r, q = (d-1)//2, 2 if d%2 else 3
    n, es = decorated(q, [(i, i+1) for i in range(q-1)], [[r, r]]*q)
    hist = analyze(n, es)
    assert hist[-1] == [q, 0, q-1] and len(hist) == r
    return dict(d=d, exponent=str(Fraction(d+1, d)), r=r, q=q, n=n,
                edges=es, history=hist)


def report():
    tests = 0
    for q in range(1, 6):
        possible = list(combinations(range(q), 2))
        for mask in range(1 << len(possible)):
            es = [e for i, e in enumerate(possible) if mask >> i & 1]
            if any(pair(i, j) in es and pair(j, k) in es and pair(i, k) in es
                   for i, j, k in combinations(range(q), 3)):
                continue
            for r in range(1, 6):
                n, edges = decorated(q, es, [[r, r, i%r] for i in range(q)])
                hist = analyze(n, edges)
                assert hist[-1] == [q, 0, len(es)] and len(hist) == r
                tests += 1
    out = []
    for d in range(4, 17):
        rec = witness(d)
        rec["edge_count"] = len(rec.pop("edges"))
        out.append(rec)
    return dict(triangle_free_base_checks=tests, witnesses=out,
                heterogeneous=analyze(*decorated(5, [(0, 1), (1, 2), (2, 3)],
                                                 [[2, 2]]*3+[[1], []])),
                two_disjoint_edges=analyze(*decorated(4, [(0, 1), (2, 3)], [[2, 2]]*4)),
                single_chain_five=analyze(*decorated(1, [], [[2, 3]])))


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    mode = cli.add_mutually_exclusive_group()
    mode.add_argument("--denominator", type=int)
    mode.add_argument("--check", action="store_true")
    args = cli.parse_args()
    if args.denominator is not None:
        print(json.dumps(witness(args.denominator), indent=2))
    else:
        data = report()
        if args.check:
            path = Path(__file__).with_name("verification") / "examples.json"
            assert data == json.loads(path.read_text(encoding="utf8"))
            print("PASS", data["triangle_free_base_checks"], "triangle-free bases and depths")
        else:
            print(json.dumps(data, indent=2))
