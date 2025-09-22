package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef ReadDirFile = go.StructType & {
    /**
        * ReadDir reads the contents of the directory and returns
        * a slice of up to n DirEntry values in directory order.
        * Subsequent calls on the same file will yield further DirEntry values.
        * 
        * If n > 0, ReadDir returns at most n DirEntry structures.
        * In this case, if ReadDir returns an empty slice, it will return
        * a non-nil error explaining why.
        * At the end of a directory, the error is io.EOF.
        * (ReadDir must return io.EOF itself, not an error wrapping io.EOF.)
        * 
        * If n <= 0, ReadDir returns all the DirEntry values from the directory
        * in a single slice. In this case, if ReadDir succeeds (reads all the way
        * to the end of the directory), it returns the slice and a nil error.
        * If it encounters an error before the end of the directory,
        * ReadDir returns the DirEntry list read until that point and a non-nil error.
        
        
    **/
    @:interfacetypeffun
    public dynamic function readDir(_n:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; };
    public dynamic function close():go.Error;
    public dynamic function read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
    public dynamic function stat():{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; };
};
