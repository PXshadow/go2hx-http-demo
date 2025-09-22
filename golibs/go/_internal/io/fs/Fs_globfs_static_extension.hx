package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep class GlobFS_static_extension {
    @:interfacetypeffun
    static public function glob(t:go._internal.io.fs.Fs_globfs.GlobFS, _pattern:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return t.glob(_pattern);
}
