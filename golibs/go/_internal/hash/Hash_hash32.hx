package go._internal.hash;
@:interface typedef Hash32 = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function sum32():go.GoUInt32;
    public dynamic function blockSize():go.GoInt;
    public dynamic function reset():Void;
    public dynamic function size():go.GoInt;
    public dynamic function sum(_0:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8>;
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
};
