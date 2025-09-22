package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef WriterAt = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function writeAt(_p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; };
};
