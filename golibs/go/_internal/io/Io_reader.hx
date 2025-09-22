package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef Reader = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
};
