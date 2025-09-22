package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef ReaderFrom = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function readFrom(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; };
};
