package go._internal.crypto.hmac;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
@:interface typedef T_marshalable = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function marshalBinary():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function unmarshalBinary(_0:go.Slice<go.GoUInt8>):go.Error;
};
