package go._internal.crypto.ecdh;
@:keep @:allow(go._internal.crypto.ecdh.Ecdh.PrivateKey_asInterface) class PrivateKey_static_extension {
    @:keep
    @:tdfield
    static public function public_( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>):go._internal.crypto.Crypto_publickey.PublicKey {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = _k;
        trace("funclit");
        throw "not implemented: public_";
    }
    @:keep
    @:tdfield
    static public function publicKey( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>):go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = _k;
        trace("funclit");
        throw "not implemented: publicKey";
    }
    @:keep
    @:tdfield
    static public function curve( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>):go._internal.crypto.ecdh.Ecdh_curve.Curve {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = _k;
        trace("funclit");
        throw "not implemented: curve";
    }
    @:keep
    @:tdfield
    static public function equal( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>, _x:go._internal.crypto.Crypto_privatekey.PrivateKey):Bool {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = _k;
        trace("funclit");
        throw "not implemented: equal";
    }
    @:keep
    @:tdfield
    static public function bytes( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>):go.Slice<go.GoUInt8> {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = _k;
        trace("funclit");
        throw "not implemented: bytes";
    }
    @:keep
    @:tdfield
    static public function eCDH( _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>, _remote:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = _k;
        trace("funclit");
        throw "not implemented: eCDH";
    }
}
