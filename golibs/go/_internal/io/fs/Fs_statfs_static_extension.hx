package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep class StatFS_static_extension {
    @:interfacetypeffun
    static public function stat(t:go._internal.io.fs.Fs_statfs.StatFS, _name:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return t.stat(_name);
}
