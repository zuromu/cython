# mode: error

cdef extern from "template_nargs_helper.hpp":
    T two_params[T](T a, T b)

def too_many_args():
    two_params[int](1, 2, 3)

def too_few_args():
    two_params[int](1)

_ERRORS = u"""
7:19: Call with wrong number of arguments (expected 2, got 3)
10:19: Call with wrong number of arguments (expected 2, got 1)
"""
