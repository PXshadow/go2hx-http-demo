package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef SubFS = go.StructType & {
    /**
        * Sub returns an FS corresponding to the subtree rooted at dir.
        
        
    **/
    @:interfacetypeffun
    public dynamic function sub(_dir:go.GoString):{ var _0 : go._internal.io.fs.Fs_fs.FS; var _1 : go.Error; };
    public dynamic function open(_0:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; };
};
