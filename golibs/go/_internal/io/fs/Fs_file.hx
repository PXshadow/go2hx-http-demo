package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:interface typedef File = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function stat():{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; };
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function close():go.Error;
};
