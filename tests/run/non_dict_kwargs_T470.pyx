# mode: run
# ticket: t470
# tag: gh8264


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


class MultiMapping(NonDict):
    # Like multidict.MultiDict: items() returns every value of a key.
    def items(self):
        return [('a', 7), ('a', 8)]

def call_multi_mapping_test():
    """
    >>> call_multi_mapping_test()
    True
    """
    return func(**MultiMapping())

def call_multi_mapping_test_kw():
    """
    >>> call_multi_mapping_test_kw()
    True
    """
    return func(b=5, **MultiMapping())
