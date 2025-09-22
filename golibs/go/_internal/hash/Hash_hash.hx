package go._internal.hash;
@:interface typedef Hash = go.StructType & {
    /**
        * Sum appends the current hash to b and returns the resulting slice.
        * It does not change the underlying hash state.
        
        
    **/
    @:interfacetypeffun
    public dynamic function sum(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8>;
    /**
        * Reset resets the Hash to its initial state.
        
        
    **/
    @:interfacetypeffun
    public dynamic function reset():Void;
    /**
        * Size returns the number of bytes Sum will return.
        
        
    **/
    @:interfacetypeffun
    public dynamic function size():go.GoInt;
    /**
        * BlockSize returns the hash's underlying block size.
        * The Write method must be able to accept any amount
        * of data, but it may operate more efficiently if all writes
        * are a multiple of the block size.
        
        
    **/
    @:interfacetypeffun
    public dynamic function blockSize():go.GoInt;
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
};
