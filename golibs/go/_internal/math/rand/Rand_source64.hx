package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:interface typedef Source64 = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function uint64():go.GoUInt64;
    public dynamic function int63():go.GoInt64;
    public dynamic function seed(_0:go.GoInt64):Void;
};
