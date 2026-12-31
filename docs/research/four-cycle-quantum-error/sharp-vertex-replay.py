from fractions import Fraction
from itertools import combinations, permutations
from math import factorial


def permutation_sign(order):
    inversions = sum(
        order[i] > order[j] for i, j in combinations(range(len(order)), 2)
    )
    return (-1) ** inversions


def replay(p):
    block_states = {order: permutation_sign(order) for order in permutations(range(p))}
    amplitudes = {
        first + second + (0,): first_sign * second_sign
        for first, first_sign in block_states.items()
        for second, second_sign in block_states.items()
    }
    norm_sq = sum(amplitude**2 for amplitude in amplitudes.values())
    assert norm_sq == factorial(p) ** 2
    anchor = 2 * p
    coefficients = (1,) * p + (-1,) * p + (0,)
    assert sum(coefficients) == 0

    energy = {}
    for i, j in combinations(range(anchor + 1), 2):
        overlap = 0
        for state, amplitude in amplitudes.items():
            swapped = list(state)
            swapped[i], swapped[j] = swapped[j], swapped[i]
            overlap += amplitude * amplitudes.get(tuple(swapped), 0)
        expected = -norm_sq if i // p == j // p else norm_sq // p
        assert overlap == expected, (p, i, j, overlap, expected)
        energy[i, j] = norm_sq - overlap
        energy[j, i] = energy[i, j]

    ordered = sum(coefficients[i] * coefficients[j] * e for (i, j), e in energy.items())
    unordered = sum(
        coefficients[i] * coefficients[j] * e for (i, j), e in energy.items() if i < j
    )
    anchored = sum(coefficients[i] ** 2 * energy[i, anchor] for i in range(anchor))
    normalized = tuple(Fraction(value, norm_sq) for value in (ordered, unordered, anchored))
    assert normalized == (2 * p * (p - 1), p * (p - 1), 2 * (p - 1))
    assert ordered == p * anchored
    return (p, norm_sq, *normalized, ordered, unordered, anchored)


if __name__ == "__main__":
    print("p norm^2 ordered unordered anchored raw_ordered raw_unordered raw_anchored")
    for dimension in (2, 3, 4):
        print(*replay(dimension))
