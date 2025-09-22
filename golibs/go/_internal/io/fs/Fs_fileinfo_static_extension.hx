package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep class FileInfo_static_extension {
    @:interfacetypeffun
    static public function sys(t:go._internal.io.fs.Fs_fileinfo.FileInfo):go.AnyInterface return t.sys();
    @:interfacetypeffun
    static public function isDir(t:go._internal.io.fs.Fs_fileinfo.FileInfo):Bool return t.isDir();
    @:interfacetypeffun
    static public function modTime(t:go._internal.io.fs.Fs_fileinfo.FileInfo):go._internal.time.Time_time.Time return t.modTime();
    @:interfacetypeffun
    static public function mode(t:go._internal.io.fs.Fs_fileinfo.FileInfo):go._internal.io.fs.Fs_filemode.FileMode return t.mode();
    @:interfacetypeffun
    static public function size(t:go._internal.io.fs.Fs_fileinfo.FileInfo):go.GoInt64 return t.size();
    @:interfacetypeffun
    static public function name(t:go._internal.io.fs.Fs_fileinfo.FileInfo):go.GoString return t.name();
}
