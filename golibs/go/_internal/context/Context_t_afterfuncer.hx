package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:interface typedef T_afterFuncer = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function afterFunc(_0:() -> Void):() -> Bool;
};
