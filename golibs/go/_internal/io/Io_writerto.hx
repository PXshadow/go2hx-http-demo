package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef WriterTo = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function writeTo(_w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; };
};
