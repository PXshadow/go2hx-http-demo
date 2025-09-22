package go._internal.crypto.ecdh;
@:keep @:allow(go._internal.crypto.ecdh.Ecdh.PublicKey_asInterface) class PublicKey_static_extension {
    @:keep
    @:tdfield
    static public function curve( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>):go._internal.crypto.ecdh.Ecdh_curve.Curve {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> = _k;
        trace("funclit");
        throw "not implemented: curve";
    }
    @:keep
    @:tdfield
    static public function equal( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>, _x:go._internal.crypto.Crypto_publickey.PublicKey):Bool {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> = _k;
        trace("funclit");
        throw "not implemented: equal";
    }
    @:keep
    @:tdfield
    static public function bytes( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>):go.Slice<go.GoUInt8> {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> = _k;
        trace("funclit");
        throw "not implemented: bytes";
    }
}
