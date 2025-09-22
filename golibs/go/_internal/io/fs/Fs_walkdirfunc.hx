package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:named @:using(go._internal.io.fs.Fs_walkdirfunc_static_extension.WalkDirFunc_static_extension) @:using(go._internal.io.fs.Fs_walkdirfunc_static_extension.WalkDirFunc_static_extension) typedef WalkDirFunc = (go.GoString, go._internal.io.fs.Fs_direntry.DirEntry, go.Error) -> go.Error;
