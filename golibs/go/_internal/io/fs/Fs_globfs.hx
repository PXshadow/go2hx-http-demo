package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef GlobFS = go.StructType & {
    /**
        * Glob returns the names of all files matching pattern,
        * providing an implementation of the top-level
        * Glob function.
        
        
    **/
    @:interfacetypeffun
    public dynamic function glob(_pattern:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; };
    public dynamic function open(_0:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; };
};
