package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef Seeker = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function seek(_offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; };
};
