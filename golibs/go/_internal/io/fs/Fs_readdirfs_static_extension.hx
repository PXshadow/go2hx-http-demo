package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep class ReadDirFS_static_extension {
    @:interfacetypeffun
    static public function readDir(t:go._internal.io.fs.Fs_readdirfs.ReadDirFS, _name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } return t.readDir(_name);
}
