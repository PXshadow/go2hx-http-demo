package go._internal.internal.testlog;
@:interface typedef Interface = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function getenv(_key:go.GoString):Void;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function stat(_file:go.GoString):Void;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function open(_file:go.GoString):Void;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function chdir(_dir:go.GoString):Void;
};
