"""Finite exact checks for the RAIA RQ03-1 research note.

This is a mathematical fixture, not a RAIA implementation or a compression
benchmark. Probabilities are exact Fractions; entropy values use numerical logs.
"""
from __future__ import annotations

from fractions import Fraction as F
from itertools import product
from math import log2
from typing import Hashable, Mapping

Symbol = Hashable


def entropy(pmf: Mapping[Symbol, F]) -> float:
    assert sum(pmf.values(), F(0)) == 1
    assert all(p >= 0 for p in pmf.values())
    return -sum(float(p) * log2(float(p)) for p in pmf.values() if p)


def marginals(joint):
    ps, pl = {}, {}
    for (s, l), p in joint.items():
        ps[s] = ps.get(s, F(0)) + p
        pl[l] = pl.get(l, F(0)) + p
    return ps, pl


def conditional_entropy_s_given_l(joint) -> float:
    _, pl = marginals(joint)
    value = 0.0
    for l, p_l in pl.items():
        conditional = {
            s: p / p_l for (s, ll), p in joint.items() if ll == l
        }
        value += float(p_l) * entropy(conditional)
    return value


def verify_chain_rule(joint):
    ps, pl = marginals(joint)
    h_joint = entropy(joint)
    h_l = entropy(pl)
    h_s_given_l = conditional_entropy_s_given_l(joint)
    assert abs(h_joint - h_l - h_s_given_l) < 1e-12
    return h_joint, h_l, h_s_given_l, entropy(ps)


def conditionally_independent_given_s(joint):
    """Check L independent of Y given S for a finite joint PMF."""
    values_s = {s for s, _, _ in joint}
    values_l = {l for _, l, _ in joint}
    values_y = {y for _, _, y in joint}
    ps = {s: sum(p for (ss, _, _), p in joint.items() if ss == s)
          for s in values_s}
    psl = {(s, l): sum(p for (ss, ll, _), p in joint.items()
                       if ss == s and ll == l)
           for s in values_s for l in values_l}
    psy = {(s, y): sum(p for (ss, _, yy), p in joint.items()
                       if ss == s and yy == y)
           for s in values_s for y in values_y}
    for s, l, y in product(values_s, values_l, values_y):
        lhs = joint.get((s, l, y), F(0)) / ps[s]
        rhs = (psl[s, l] / ps[s]) * (psy[s, y] / ps[s])
        if lhs != rhs:
            return False
    return True


def main():
    # Perfectly correlated predictive state and lineage: S=L=Y is one bit.
    # Conditional independence L ⟂ Y | S holds, but separate coding costs 2 bits.
    perfect = {(0, 0): F(1, 2), (1, 1): F(1, 2)}
    h_joint, h_l, h_s_given_l, h_s = verify_chain_rule(perfect)
    perfect_sly = {
        (0, 0, 0): F(1, 2),
        (1, 1, 1): F(1, 2),
    }
    assert conditionally_independent_given_s(perfect_sly)
    assert h_joint == 1.0 and h_l + h_s == 2.0
    assert h_s_given_l == 0.0
    assert abs(h_joint - (h_l + h_s_given_l)) < 1e-12

    # Independent predictive and lineage bits: no joint coding gain.
    independent = {
        (s, l): F(1, 4) for s, l in product((0, 1), repeat=2)
    }
    h_ind, h_ind_l, h_ind_cond, h_ind_s = verify_chain_rule(independent)
    assert h_ind == 2.0 and h_ind_l + h_ind_cond == 2.0
    assert h_ind_s == 1.0 and h_ind_cond == 1.0

    # Partial correlation: exact joint rate is log2(3).
    partial = {
        (0, 0): F(1, 3),
        (0, 1): F(1, 3),
        (1, 1): F(1, 3),
    }
    h_part, h_part_l, h_part_cond, _ = verify_chain_rule(partial)
    assert abs(h_part - log2(3)) < 1e-12
    assert abs(h_part_l + h_part_cond - log2(3)) < 1e-12
    assert h_part < 2 * 0.9182958340544896

    # Query-switching counterexample: current query and lineage agree, but
    # a later permitted query distinguishes the histories.
    histories = (0, 1)
    lineage = {h: "same-lineage" for h in histories}
    q_now = {h: (F(1), F(0)) for h in histories}
    q_later = {
        0: (F(1), F(0)),
        1: (F(0), F(1)),
    }
    assert q_now[0] == q_now[1] and lineage[0] == lineage[1]
    assert q_later[0] != q_later[1]
    assert len({(q_now[h], lineage[h]) for h in histories}) == 1
    assert len({(q_now[h], q_later[h], lineage[h]) for h in histories}) == 2

    print("RQ03-1 exact finite checks: PASS")
    print(f"perfect correlation: H(S,L)={h_joint:.12f}; H(S)+H(L)={h_s+h_l:.12f}")
    print(f"independence: H(S,L)={h_ind:.12f}; H(L)+H(S|L)={h_ind_l+h_ind_cond:.12f}")
    print(f"partial correlation: H(S,L)={h_part:.12f}; conditional chain sum={h_part_l+h_part_cond:.12f}")
    print("conditional-independence/additivity counterexample: PASS")
    print("future-query-switching counterexample: PASS")


if __name__ == "__main__":
    main()
