# mode: run
# cython: infer_types=True
# cython: language_level=3

def int_after_float(text):
    """
    >>> int_after_float("3")
    3
    >>> int_after_float("12345678901234567891")
    12345678901234567891
    """
    total = 0.0
    if text:
        total = int(text)
    return total

def int_after_float_loop(n):
    """
    >>> int_after_float_loop(7)
    7
    """
    for t in 1.5, 2.5:
        pass
    t = int(n)
    return t
