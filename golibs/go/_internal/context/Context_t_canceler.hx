package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:interface typedef T_canceler = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function _cancel(_removeFromParent:Bool, _err:go.Error, _cause:go.Error):Void;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function done():go.Chan<{ }>;
};
