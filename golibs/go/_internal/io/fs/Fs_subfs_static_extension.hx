package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep class SubFS_static_extension {
    @:interfacetypeffun
    static public function sub(t:go._internal.io.fs.Fs_subfs.SubFS, _dir:go.GoString):{ var _0 : go._internal.io.fs.Fs_fs.FS; var _1 : go.Error; } return t.sub(_dir);
}
