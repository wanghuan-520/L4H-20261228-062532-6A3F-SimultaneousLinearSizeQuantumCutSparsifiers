from fractions import Fraction as F
from itertools import combinations, permutations

EDGES = tuple(combinations(range(4), 2))
MATCHING = ((0, 1), (2, 3))
KEPT_CROSS = ((0, 3), (1, 2))


def laplacian(states, action, weights):
    index = {state: i for i, state in enumerate(states)}
    matrix = [[F(0) for _ in states] for _ in states]
    for i, state in enumerate(states):
        for edge in EDGES:
            weight = weights[edge]
            matrix[i][i] += weight
            matrix[i][index[action(state, edge)]] -= weight
    return matrix


def swap_vertex(vertex, edge):
    i, j = edge
    if vertex == i:
        return j
    if vertex == j:
        return i
    return vertex


def swap_permutation(state, edge):
    return tuple(swap_vertex(vertex, edge) for vertex in state)


def swap_subset(state, edge):
    return tuple(sorted(swap_vertex(vertex, edge) for vertex in state))


def is_psd(matrix):
    matrix = [row.copy() for row in matrix]
    size = len(matrix)
    for pivot in range(size):
        value = matrix[pivot][pivot]
        if value < 0:
            return False
        if value == 0:
            if any(matrix[pivot][j] for j in range(pivot + 1, size)):
                return False
            continue
        for i in range(pivot + 1, size):
            for j in range(pivot + 1, size):
                matrix[i][j] -= matrix[i][pivot] * matrix[pivot][j] / value
    return True


def comparable(base, output, error):
    upper = [[(1 + error) * w - u for w, u in zip(wrow, urow)]
             for wrow, urow in zip(base, output)]
    lower = [[u - (1 - error) * w for w, u in zip(wrow, urow)]
             for wrow, urow in zip(base, output)]
    return is_psd(upper) and is_psd(lower)


def output_weights(a, b):
    return {edge: a if edge in MATCHING else b if edge in KEPT_CROSS else F(0)
            for edge in EDGES}


for q_error in (F(1, 4), F(1, 3), F(2, 5), F(1, 2), F(2, 3)):
    delta = 4 * q_error**2 / (1 - 2 * q_error**2)
    base_weights = {edge: F(2) if edge in MATCHING else delta for edge in EDGES}
    quantum_weights = output_weights(2 + delta / 2, delta * (4 + delta) / (2 + delta))
    cl_error = delta / (2 + 2 * delta)
    classical_weights = output_weights((1 - cl_error) * (2 + delta),
                                       (1 - cl_error) * 2 * delta)
    vertices = tuple(range(4))
    classical_base = laplacian(vertices, swap_vertex, base_weights)
    classical_output = laplacian(vertices, swap_vertex, classical_weights)
    assert comparable(classical_base, classical_output, cl_error)
    assert not comparable(classical_base, classical_output, cl_error * F(99, 100))
    qubit_states = tuple(combinations(range(4), 2))
    qubit_base = laplacian(qubit_states, swap_subset, base_weights)
    qubit_output = laplacian(qubit_states, swap_subset, quantum_weights)
    assert comparable(qubit_base, qubit_output, q_error)
    assert not comparable(qubit_base, qubit_output, q_error * F(99, 100))
    regular_states = tuple(permutations(range(4)))
    regular_base = laplacian(regular_states, swap_permutation, base_weights)
    regular_output = laplacian(regular_states, swap_permutation, quantum_weights)
    assert comparable(regular_base, regular_output, q_error)
    print(f"delta={delta}: classical={cl_error}, quantum={q_error}; exact PSD checks passed")
