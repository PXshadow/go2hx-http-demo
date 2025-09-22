package go._internal.crypto.ecdh;
@:keep @:allow(go._internal.crypto.ecdh.Ecdh.T_x25519Curve_asInterface) class T_x25519Curve_static_extension {
    @:keep
    @:tdfield
    static public function newPublicKey( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_x25519curve.T_x25519Curve>, _key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_x25519curve.T_x25519Curve> = _c;
        trace("funclit");
        throw "not implemented: newPublicKey";
    }
    @:keep
    @:tdfield
    static public function newPrivateKey( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_x25519curve.T_x25519Curve>, _key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_x25519curve.T_x25519Curve> = _c;
        trace("funclit");
        throw "not implemented: newPrivateKey";
    }
    @:keep
    @:tdfield
    static public function generateKey( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_x25519curve.T_x25519Curve>, _rand:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_x25519curve.T_x25519Curve> = _c;
        trace("funclit");
        throw "not implemented: generateKey";
    }
    @:keep
    @:tdfield
    static public function string( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_x25519curve.T_x25519Curve>):go.GoString {
        @:recv var _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_x25519curve.T_x25519Curve> = _c;
        trace("funclit");
        throw "not implemented: string";
    }
}
