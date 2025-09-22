package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef FS = go.StructType & {
    /**
        * Open opens the named file.
        * 
        * When Open returns an error, it should be of type *PathError
        * with the Op field set to "open", the Path field set to name,
        * and the Err field describing the problem.
        * 
        * Open should reject attempts to open names that do not satisfy
        * ValidPath(name), returning a *PathError with Err set to
        * ErrInvalid or ErrNotExist.
        
        
    **/
    @:interfacetypeffun
    public dynamic function open(_name:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; };
};
