package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep class File_static_extension {
    @:interfacetypeffun
    static public function close(t:go._internal.io.fs.Fs_file.File):go.Error return t.close();
    @:interfacetypeffun
    static public function read(t:go._internal.io.fs.Fs_file.File, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return t.read(_0);
    @:interfacetypeffun
    static public function stat(t:go._internal.io.fs.Fs_file.File):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return t.stat();
}
