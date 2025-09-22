package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
@:named @:using(go._internal.path.filepath.Filepath_walkfunc_static_extension.WalkFunc_static_extension) @:using(go._internal.path.filepath.Filepath_walkfunc_static_extension.WalkFunc_static_extension) typedef WalkFunc = (go.GoString, go._internal.io.fs.Fs_fileinfo.FileInfo, go.Error) -> go.Error;
