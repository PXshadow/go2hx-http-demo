package go._internal.crypto.hmac;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
@:keep class T_marshalable_static_extension {
    @:interfacetypeffun
    static public function unmarshalBinary(t:go._internal.crypto.hmac.Hmac_t_marshalable.T_marshalable, _0:go.Slice<go.GoUInt8>):go.Error return t.unmarshalBinary(_0);
    @:interfacetypeffun
    static public function marshalBinary(t:go._internal.crypto.hmac.Hmac_t_marshalable.T_marshalable):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return t.marshalBinary();
}
