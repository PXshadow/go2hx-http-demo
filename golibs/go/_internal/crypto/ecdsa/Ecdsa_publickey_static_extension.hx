package go._internal.crypto.ecdsa;
@:keep @:allow(go._internal.crypto.ecdsa.Ecdsa.PublicKey_asInterface) class PublicKey_static_extension {
    @:keep
    @:tdfield
    static public function equal( _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>, _x:go._internal.crypto.Crypto_publickey.PublicKey):Bool {
        @:recv var _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = _pub;
        trace("funclit");
        throw "not implemented: equal";
    }
    @:keep
    @:tdfield
    static public function eCDH( _k:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>; var _1 : go.Error; } {
        @:recv var _k:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = _k;
        trace("funclit");
        throw "not implemented: eCDH";
    }
    @:embedded
    @:embeddededffieldsffun
    public static function scalarMult( __self__:go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey, _0:go.Ref<go._internal.math.big.Big_int_.Int_>, _1:go.Ref<go._internal.math.big.Big_int_.Int_>, _2:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_5 __self__.scalarMult(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function scalarBaseMult( __self__:go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey, _0:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_5 __self__.scalarBaseMult(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function params( __self__:go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey):go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams> return @:_5 __self__.params();
    @:embedded
    @:embeddededffieldsffun
    public static function isOnCurve( __self__:go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey, _0:go.Ref<go._internal.math.big.Big_int_.Int_>, _1:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool return @:_5 __self__.isOnCurve(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function double( __self__:go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey, _0:go.Ref<go._internal.math.big.Big_int_.Int_>, _1:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_5 __self__.double(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function add( __self__:go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey, _0:go.Ref<go._internal.math.big.Big_int_.Int_>, _1:go.Ref<go._internal.math.big.Big_int_.Int_>, _2:go.Ref<go._internal.math.big.Big_int_.Int_>, _3:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_5 __self__.add(_0, _1, _2, _3);
}
