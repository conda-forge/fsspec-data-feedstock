from ctypes import CDLL
from pathlib import Path
import sys

import fsspec_data
from fsspec_data.fsspec_data import linked_to_libfsspec_data

prefix = Path(sys.base_prefix)
if sys.platform == "win32":
    prefix = prefix / "Library"

assert linked_to_libfsspec_data()
assert Path(fsspec_data.get_prefix()) == prefix
assert (Path(fsspec_data.get_include()) / "fsspec_data.h").is_file()

names = {"darwin": "libfsspec_data.dylib", "win32": "fsspec_data.dll"}
name = names.get(sys.platform, "libfsspec_data.so")
assert not (Path(fsspec_data.__file__).parent / "lib" / name).exists()
library = Path(fsspec_data.get_library_dirs()[0]) / name
assert CDLL(str(library)).fsspec_data_abi_version() == 1
if sys.platform == "win32":
    assert any((Path(directory) / "fsspec_data.lib").is_file() for directory in fsspec_data.get_library_dirs())
