package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep class FS_static_extension {
    @:interfacetypeffun
    static public function open(t:go._internal.io.fs.Fs_fs.FS, _name:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; } return t.open(_name);
}
