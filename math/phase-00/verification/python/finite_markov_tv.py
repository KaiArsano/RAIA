"""Exact-arithmetic Phase 00 sanity check; not a proof of a general theorem."""

from fractions import Fraction


def total_variation(left: tuple[Fraction, ...], right: tuple[Fraction, ...]) -> Fraction:
    if len(left) != len(right):
        raise ValueError("Distributions must have the same finite support.")
    if sum(left) != 1 or sum(right) != 1:
        raise ValueError("Inputs must be normalized distributions.")
    if any(value < 0 for value in left + right):
        raise ValueError("Probabilities must be nonnegative.")
    return sum(abs(a - b) for a, b in zip(left, right)) / 2


def apply_row_stochastic_kernel(
    distribution: tuple[Fraction, ...],
    kernel: tuple[tuple[Fraction, ...], ...],
) -> tuple[Fraction, ...]:
    if len(distribution) != len(kernel):
        raise ValueError("Kernel row count must match input support.")
    if not kernel:
        raise ValueError("Kernel must contain at least one row.")
    output_width = len(kernel[0])
    if output_width == 0 or any(len(row) != output_width for row in kernel):
        raise ValueError("Kernel must be a non-empty rectangular matrix.")
    if any(value < 0 for row in kernel for value in row):
        raise ValueError("Kernel entries must be nonnegative.")
    if any(sum(row) != 1 for row in kernel):
        raise ValueError("Every kernel row must sum to one.")
    if sum(distribution) != 1 or any(value < 0 for value in distribution):
        raise ValueError("Input must be a probability distribution.")

    return tuple(
        sum(distribution[i] * kernel[i][j] for i in range(len(distribution)))
        for j in range(output_width)
    )


def main() -> None:
    p = (Fraction(4, 5), Fraction(1, 5))
    q = (Fraction(3, 10), Fraction(7, 10))
    kernel = (
        (Fraction(9, 10), Fraction(1, 10)),
        (Fraction(1, 5), Fraction(4, 5)),
    )

    p_after = apply_row_stochastic_kernel(p, kernel)
    q_after = apply_row_stochastic_kernel(q, kernel)
    input_tv = total_variation(p, q)
    output_tv = total_variation(p_after, q_after)

    assert p_after == (Fraction(19, 25), Fraction(6, 25))
    assert q_after == (Fraction(41, 100), Fraction(59, 100))
    assert input_tv == Fraction(1, 2)
    assert output_tv == Fraction(7, 20)
    assert output_tv <= input_tv

    print("Python exact-arithmetic check: PASS")
    print(f"P K = {p_after}")
    print(f"Q K = {q_after}")
    print(f"input total variation = {input_tv}")
    print(f"output total variation = {output_tv}")
    print("scope: this finite example only; no general contraction theorem proved")


if __name__ == "__main__":
    main()