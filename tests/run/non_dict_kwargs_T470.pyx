# mode: run
# ticket: t470


def func(**kwargs):
    """
    >>> func(**{'a' : 7})
    True
    >>> func(**SubDict())
    True
    >>> func(**NonDict())
    True
    """
    return type(kwargs) is dict and kwargs['a'] == 7


class NonDict(object):
   def __getitem__(self, k):
       assert k == 'a'
       return 7
   def keys(self):
       return ['a']

def call_non_dict_test():
    """
    >>> call_non_dict_test()
    True
    """
    return func(**NonDict())

def call_non_dict_test_kw():
    """
    >>> call_non_dict_test_kw()
    True
    """
    return func(b=5, **NonDict())


class SubDict(dict):
    def __init__(self):
        self['a'] = 7

def call_sub_dict_test():
    """
    >>> call_sub_dict_test()
    True
    """
    return func(**SubDict())

def call_sub_dict_test_kw():
    """
    >>> call_sub_dict_test_kw()
    True
    """
    return func(b=5, **SubDict())


class MultiItemsDict(object):
    """A mapping whose ``items()`` yields the same key twice, like ``multidict.MultiDict``."""
    def keys(self):
        return ['a']
    def __getitem__(self, k):
        assert k == 'a'
        return 7
    def items(self):
        return [('a', 7), ('a', 7)]


def call_multi_items_test():
    """
    >>> call_multi_items_test()
    (7, 5)
    """
    def f(**kwargs):
        return kwargs['a'], kwargs['b']
    return f(b=5, **MultiItemsDict())


def call_with_pairs():
    """
    >>> call_with_pairs()
    Traceback (most recent call last):
    TypeError: 'list' object is not a mapping
    """
    def f(**kwargs):
        return kwargs
    return f(**[('a', 7)])


def call_with_pairs_after_kw():
    """
    >>> call_with_pairs_after_kw()
    Traceback (most recent call last):
    TypeError: 'list' object is not a mapping
    """
    def f(**kwargs):
        return kwargs
    return f(a=1, **[('b', 2)])
