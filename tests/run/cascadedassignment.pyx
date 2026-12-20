# mode: run

import cython

@cython.test_fail_if_path_exists(
    '//CascadedAssignmentNode//CoerceFromPyTypeNode',
    '//CascadedAssignmentNode//CoerceToPyTypeNode',
)
@cython.test_assert_path_exists('//CascadedAssignmentNode')
def test_cascaded_assignment_simple():
    """
    >>> test_cascaded_assignment_simple()
    5
    """
    a = b = c = 5
    return a

@cython.test_fail_if_path_exists(
    '//CascadedAssignmentNode//CoerceFromPyTypeNode',
    '//CascadedAssignmentNode//CoerceToPyTypeNode',
)
@cython.test_assert_path_exists('//CascadedAssignmentNode')
def test_cascaded_assignment_typed():
    """
    >>> test_cascaded_assignment_typed()
    int Python object double
    (5, 5, 5.0)
    """
    cdef int a
    cdef object b
    cdef double c

    a = b = c = 5

    print cython.typeof(a), cython.typeof(b), cython.typeof(c)
    return a, b, c

def test_cascaded_assignment_builtin_expr():
    """
    This test is useful as previously the rhs expr node got replaced resulting
    in CloneNode generating None in the C source.

    >>> test_cascaded_assignment_builtin_expr()
    (10.0, 10.0, 10.0)
    """
    a = b = c = float(10)
    return a, b, c

def expr():
    print "expr called"
    return 10

def test_cascaded_assignment_evaluate_expr():
    """
    >>> test_cascaded_assignment_evaluate_expr()
    expr called
    (10.0, 10.0, 10.0)
    """
    a = b = c = float(expr())
    return a, b, c


def test_overwrite():
    """
    >>> test_overwrite()
    {0: {1: {2: {}}}}
    """
    x = a = {}
    for i in range(3):
        a[i] = a = {}
    assert a == {}
    return x


def test_inferred_variables():
    """
    >>> test_inferred_variables()
    True
    """
    # Reported in https://github.com/cython/cython/issues/7937
    mapping: dict[int, int] = {}
    for line_number, _content in enumerate([]):
        part = line_number

    part = offset = 0

    for address in range(0, 1):
        if line_number := mapping.get(address):
            part = line_number
            offset = part
            print(offset)

    print(cython.typeof(offset) in ('Python object', 'int object') or cython.typeof(offset))


def test_cascaded_assignment_tuple_targets():
    """
    The targets of a cascade are assigned in source order, so each target
    must be unpacked completely before the next one is assigned.

    >>> test_cascaded_assignment_tuple_targets()
    ([2, 1], (1, 2), ([2, 1], []))
    """
    a = [0, 0]
    a[0], a[1] = a[1], a[0] = 1, 2

    b = [0, 0]
    b[0], b[1] = b = 1, 2

    c = [0, 0]
    c[0], c[1] = c[1], c[0], *rest = 1, 2
    return a, b, (c, rest)


def test_cascaded_assignment_tuple_targets_evaluate_rhs_once():
    """
    >>> test_cascaded_assignment_tuple_targets_evaluate_rhs_once()
    ([1, 2], [2, 1])
    """
    calls = []
    def value(x):
        calls.append(x)
        return x

    a = [0, 0]
    a[0], a[1] = a[1], a[0] = value(1), value(2)
    return calls, a
