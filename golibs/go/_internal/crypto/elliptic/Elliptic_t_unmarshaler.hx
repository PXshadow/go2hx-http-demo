package go._internal.crypto.elliptic;
@:interface typedef T_unmarshaler = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function unmarshal(_0:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function unmarshalCompressed(_0:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
};
