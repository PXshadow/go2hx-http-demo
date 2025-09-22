package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
@:keep @:follow @:using(go._internal.path.filepath.Filepath_walkfunc_static_extension.WalkFunc_static_extension) @:using(go._internal.path.filepath.Filepath_walkfuncpointer_static_extension.WalkFuncPointer_static_extension) typedef WalkFuncPointer = go.Pointer<go._internal.path.filepath.Filepath_walkfunc.WalkFunc>;
