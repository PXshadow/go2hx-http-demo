package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:interface typedef Source = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function int63():go.GoInt64;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function seed(_seed:go.GoInt64):Void;
};
