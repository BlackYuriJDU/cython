# mode: run
# tag: allow_unknown_names, gh8263

assert "NEW" not in globals()

globals().update(NEW=True)

assert "NEW" in globals()


def default_args(value=NEW):
    """
    >>> default_args()
    True
    """
    return value


def globals_as_value():
    """
    >>> import builtins
    >>> globals_as_value() is builtins.globals
    True
    """
    func = globals
    return func


def globals_in_namespace():
    """
    >>> ns = globals_in_namespace()
    >>> ns['globals'].__name__
    'globals'
    """
    return {'globals': globals}
