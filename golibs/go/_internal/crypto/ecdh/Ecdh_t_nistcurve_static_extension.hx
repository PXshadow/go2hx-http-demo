package go._internal.crypto.ecdh;
@:keep @:allow(go._internal.crypto.ecdh.Ecdh.T_nistCurve_asInterface) class T_nistCurve_static_extension {
    @:keep
    @:tdfield
    overload inline extern static public function newPublicKey<Point>( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>>, _key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>; var _1 : go.Error; } return newPublicKey__tp__0(_c, _key);
    @:tdfield
    static public function newPublicKey__tp__0<Point>( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>>, _key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>> = _c;
        trace("funclit");
        throw "not implemented: newPublicKey";
    }
    @:keep
    @:tdfield
    overload inline extern static public function newPrivateKey<Point>( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>>, _key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } return newPrivateKey__tp__0(_c, _key);
    @:tdfield
    static public function newPrivateKey__tp__0<Point>( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>>, _key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>> = _c;
        trace("funclit");
        throw "not implemented: newPrivateKey";
    }
    @:keep
    @:tdfield
    overload inline extern static public function generateKey<Point>( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>>, _rand:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } return generateKey__tp__0(_c, _rand);
    @:tdfield
    static public function generateKey__tp__0<Point>( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>>, _rand:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>> = _c;
        trace("funclit");
        throw "not implemented: generateKey";
    }
    @:keep
    @:tdfield
    overload inline extern static public function string<Point>( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>>):go.GoString return string__tp__0(_c);
    @:tdfield
    static public function string__tp__0<Point>( _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>>):go.GoString {
        @:recv var _c:go.Ref<go._internal.crypto.ecdh.Ecdh_t_nistcurve.T_nistCurve<Point>> = _c;
        trace("funclit");
        throw "not implemented: string";
    }
}
