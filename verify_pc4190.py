#!/usr/bin/env python3
"""Offline exact checks for the angular and mixed residue calculations.

Run with python3 -I -B verify_pc4190.py. The finite tests check identities
and conventions used in the proof. The estimates for arbitrary levels and
polarizations are analytical and are not inferred from this computation.
"""

from fractions import Fraction
from math import comb, factorial


HALF = Fraction(1, 2)
LAMBDA = 7 * HALF
LEVELS = 40
MAX_DEGREE = 2 * LEVELS - 2


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def multiply(left, right):
    """Coefficients are in ascending order."""
    result = [0] * (len(left) + len(right) - 1)
    for i, a in enumerate(left):
        for j, b in enumerate(right):
            result[i + j] += a * b
    return result


def satellite(level):
    """Return the power coefficients and an independent Laurent expansion."""
    poly = [1]
    laurent = [1]
    for r in range(1, level):
        for shift in (r - 1, r + 1):
            offset = 2 * shift - level
            poly = multiply(poly, [offset, level])
            # Substitute x = (z + 1/z)/2 and clear 4z in each factor.
            laurent = multiply(laurent, [level, 2 * offset, level])
    degree = len(poly) - 1
    scale = factorial(level - 1) * factorial(level + 1)
    return ([Fraction(c, scale * 2**degree) for c in poly],
            [Fraction(c, scale * 4**degree) for c in laurent[degree:]])


def gamma_check(level, poly):
    """Check the shifted gamma ratio after clearing its rational denominator."""
    t = [-level * HALF, level * HALF]
    u = [-level * HALF, -level * HALF]
    ordinary = [Fraction(1, factorial(level) ** 2)]
    for r in range(1, level):
        factor = [t[0] + r, t[1]]
        ordinary = multiply(ordinary, multiply(factor, factor))
    left = multiply(multiply([1 + level], poly),
                    multiply([1 + t[0], t[1]], [1 + u[0], u[1]]))
    right = multiply(multiply([level], ordinary), multiply(t, u))
    check(left == right, f"gamma recurrence at level {level}")


def harmonic_dimension(j):
    return comb(j + 8, 8) - (comb(j + 6, 8) if j >= 2 else 0)


def moment_table():
    """Integrate monomials on the direction sphere against normalized harmonics."""
    moments = [Fraction(1), Fraction(0)]
    for i in range(2, 2 * MAX_DEGREE + 1):
        moments.append(moments[i - 2] * Fraction(i - 1, i + 7))
    # Normalized Gegenbauer recurrence on the eight-sphere.
    harmonics = [[1], [0, 1]]
    for j in range(1, MAX_DEGREE):
        current = [0] + [(2 * j + 7) * a for a in harmonics[j]]
        for k, a in enumerate(harmonics[j - 1]):
            current[k] -= j * a
        harmonics.append([Fraction(a, j + 7) for a in current])
    table = []
    for j, basis in enumerate(harmonics):
        check(sum(basis) == 1, f"normalization at spin {j}")
        row = []
        for m in range(MAX_DEGREE + 1):
            if (m - j) % 2:
                row.append(0)
            else:
                row.append(sum(basis[k] * moments[k + m]
                               for k in range(j % 2, j + 1, 2)))
        check(all(value == 0 for value in row[:j]), f"orthogonality at spin {j}")
        table.append(row)
    return table


def filter_table():
    """Exact coefficients of the beta expectation and prefactor in (T2)."""
    table = [[]]
    prefactor = Fraction(1)
    for j in range(1, MAX_DEGREE + 1):
        prefactor *= j / (LAMBDA + j)
        coefficient = prefactor
        row = []
        for k in range((MAX_DEGREE - j) // 2 + 1):
            row.append(coefficient * Fraction(j + 2 * k, j))
            coefficient *= (k - LAMBDA) * (j + k) / ((k + 1) * (j + LAMBDA + 1 + k))
        table.append(row)
    return table


def angular_checks():
    moments = moment_table()
    filters = filter_table()
    negatives = 0
    highest_negative = -1
    checked = 0
    for n in range(1, LEVELS + 1):
        poly, laurent = satellite(n)
        gamma_check(n, poly)
        check(all(c == 0 for c in poly[1::2]), f"crossing at level {n}")
        eigenvalues = []
        for j in range(len(poly)):
            direct = sum(poly[k] * moments[j][k] for k in range(j, len(poly), 2))
            eigenvalues.append(direct)
            if j:
                contour = sum(a * b for a, b in zip(filters[j], laurent[j::2]))
                check(direct == contour, f"angular inversion at level {n}, spin {j}")
                checked += 1
            if direct < 0:
                negatives += 1
                highest_negative = max(highest_negative, j)
        check(eigenvalues[-1] > 0, f"leading partial wave at level {n}")
        trace = sum(harmonic_dimension(j) * p for j, p in enumerate(eigenvalues))
        target = HALF if n == 1 else 0
        check(trace == sum(poly) == target, f"forward sum at level {n}")
        if n == 2:
            check(eigenvalues == [Fraction(-4, 27), 0, Fraction(1, 297)],
                  "signed second residue")
    print(f"Exact gamma and forward identities at {LEVELS} levels")
    print(f"Angular inversion agrees in {checked} positive-degree tests")
    print(f"Observed {negatives} negative eigenvalues, highest degree {highest_negative}")


def add_scaled(target, vector, scale):
    for key, c in vector.items():
        value = target.get(key, 0) + scale * c
        if value:
            target[key] = value
        else:
            target.pop(key, None)


def rotation(i, j, vector):
    """Derivative of a simultaneous rotation on two vector factors."""
    result = {}
    for (a, b), value in vector.items():
        if a == i or a == j:
            add_scaled(result, {(i + j - a, b): value}, 1 if a == j else -1)
        if b == i or b == j:
            add_scaled(result, {(a, i + j - b): value}, 1 if b == j else -1)
    return result


def casimir(a, b, dimension):
    """Closed formula from the scalar, antisymmetric and traceless sectors."""
    if a >= dimension or b >= dimension:
        return {} if min(a, b) >= dimension else {(a, b): dimension - 1}
    result = {(a, b): 2 * (dimension - 1)}
    add_scaled(result, {(b, a): 1}, 2)
    if a == b:
        add_scaled(result, {(k, k): 1 for k in range(dimension)}, -2)
    return result


def rotation_checks():
    # The last coordinate is the base direction of the sphere.
    count = 0
    for a in range(9):
        for b in range(9):
            vector = {(a, b): 1}
            difference = casimir(a, b, 9)
            add_scaled(difference, casimir(a, b, 8), -1)
            for i in range(8):
                add_scaled(difference, rotation(i, 8, rotation(i, 8, vector)), 1)
                for j in range(i):
                    commutator = rotation(i, 8, rotation(j, 8, vector))
                    add_scaled(commutator, rotation(j, 8, rotation(i, 8, vector)), -1)
                    add_scaled(commutator, rotation(i, j, vector), 1)
                    check(not commutator, f"rotation bracket at {(a, b, i, j)}")
                    count += 1
            check(not difference, f"Casimir difference at {(a, b)}")
    print(f"Casimir splitting on 81 tensor basis vectors and {count} rotation brackets")


if __name__ == "__main__":
    angular_checks()
    rotation_checks()
