package go._internal.os;
@:interface typedef Signal = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function string():go.GoString;
    /**
        
        
        * to distinguish from other Stringers
    **/
    @:interfacetypeffun
    public dynamic function signal():Void;
};
