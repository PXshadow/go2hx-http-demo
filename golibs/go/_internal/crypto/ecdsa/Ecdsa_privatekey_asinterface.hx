package go._internal.crypto.ecdsa;
class PrivateKey_asInterface {
    @:keep
    public dynamic function sign(_rand:go._internal.io.Io_reader.Reader, _digest:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_signeropts.SignerOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.sign(_rand, _digest, _opts);
    @:keep
    public dynamic function equal(_x:go._internal.crypto.Crypto_privatekey.PrivateKey):Bool return @:_0 __self__.value.equal(_x);
    @:keep
    public dynamic function public_():go._internal.crypto.Crypto_publickey.PublicKey return @:_0 __self__.value.public_();
    @:keep
    public dynamic function eCDH():{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } return @:_0 __self__.value.eCDH();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function scalarMult(_0:go.Ref<go._internal.math.big.Big_int_.Int_>, _1:go.Ref<go._internal.math.big.Big_int_.Int_>, _2:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.scalarMult(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function scalarBaseMult(_0:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.scalarBaseMult(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function params():go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams> return @:_0 __self__.value.params();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function isOnCurve(_0:go.Ref<go._internal.math.big.Big_int_.Int_>, _1:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool return @:_0 __self__.value.isOnCurve(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function double(_0:go.Ref<go._internal.math.big.Big_int_.Int_>, _1:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.double(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function add(_0:go.Ref<go._internal.math.big.Big_int_.Int_>, _1:go.Ref<go._internal.math.big.Big_int_.Int_>, _2:go.Ref<go._internal.math.big.Big_int_.Int_>, _3:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.add(_0, _1, _2, _3);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.ecdsa.Ecdsa_privatekeypointer.PrivateKeyPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
