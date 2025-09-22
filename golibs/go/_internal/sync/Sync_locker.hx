package go._internal.sync;
@:interface typedef Locker = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function lock():Void;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function unlock():Void;
};
