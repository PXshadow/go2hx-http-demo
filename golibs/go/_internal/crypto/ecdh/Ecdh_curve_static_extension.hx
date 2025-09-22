package go._internal.crypto.ecdh;
@:keep class Curve_static_extension {
    @:interfacetypeffun
    static public function newPublicKey(t:go._internal.crypto.ecdh.Ecdh_curve.Curve, _key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>; var _1 : go.Error; } return t.newPublicKey(_key);
    @:interfacetypeffun
    static public function newPrivateKey(t:go._internal.crypto.ecdh.Ecdh_curve.Curve, _key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } return t.newPrivateKey(_key);
    @:interfacetypeffun
    static public function generateKey(t:go._internal.crypto.ecdh.Ecdh_curve.Curve, _rand:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } return t.generateKey(_rand);
}
