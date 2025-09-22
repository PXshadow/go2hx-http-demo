package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef StatFS = go.StructType & {
    /**
        * Stat returns a FileInfo describing the file.
        * If there is an error, it should be of type *PathError.
        
        
    **/
    @:interfacetypeffun
    public dynamic function stat(_name:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; };
    public dynamic function open(_0:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; };
};
