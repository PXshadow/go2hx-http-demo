package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep class DirEntry_static_extension {
    @:interfacetypeffun
    static public function info(t:go._internal.io.fs.Fs_direntry.DirEntry):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return t.info();
    @:interfacetypeffun
    static public function type(t:go._internal.io.fs.Fs_direntry.DirEntry):go._internal.io.fs.Fs_filemode.FileMode return t.type();
    @:interfacetypeffun
    static public function isDir(t:go._internal.io.fs.Fs_direntry.DirEntry):Bool return t.isDir();
    @:interfacetypeffun
    static public function name(t:go._internal.io.fs.Fs_direntry.DirEntry):go.GoString return t.name();
}
