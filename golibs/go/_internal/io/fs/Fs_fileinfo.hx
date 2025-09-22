package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef FileInfo = go.StructType & {
    /**
        
        
        * base name of the file
    **/
    @:interfacetypeffun
    public dynamic function name():go.GoString;
    /**
        
        
        * length in bytes for regular files; system-dependent for others
    **/
    @:interfacetypeffun
    public dynamic function size():go.GoInt64;
    /**
        
        
        * file mode bits
    **/
    @:interfacetypeffun
    public dynamic function mode():go._internal.io.fs.Fs_filemode.FileMode;
    /**
        
        
        * modification time
    **/
    @:interfacetypeffun
    public dynamic function modTime():go._internal.time.Time_time.Time;
    /**
        
        
        * abbreviation for Mode().IsDir()
    **/
    @:interfacetypeffun
    public dynamic function isDir():Bool;
    /**
        
        
        * underlying data source (can return nil)
    **/
    @:interfacetypeffun
    public dynamic function sys():go.AnyInterface;
};
