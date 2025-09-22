package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef ReadDirFS = go.StructType & {
    /**
        * ReadDir reads the named directory
        * and returns a list of directory entries sorted by filename.
        
        
    **/
    @:interfacetypeffun
    public dynamic function readDir(_name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; };
    public dynamic function open(_0:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; };
};
