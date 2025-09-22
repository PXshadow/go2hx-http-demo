package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef ReadFileFS = go.StructType & {
    /**
        * ReadFile reads the named file and returns its contents.
        * A successful call returns a nil error, not io.EOF.
        * (Because ReadFile reads the whole file, the expected EOF
        * from the final Read is not treated as an error to be reported.)
        * 
        * The caller is permitted to modify the returned byte slice.
        * This method should return a copy of the underlying data.
        
        
    **/
    @:interfacetypeffun
    public dynamic function readFile(_name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    public dynamic function open(_0:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; };
};
