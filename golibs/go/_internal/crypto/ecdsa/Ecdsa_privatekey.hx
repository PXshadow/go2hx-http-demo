package go._internal.crypto.ecdsa;
@:structInit @:using(go._internal.crypto.ecdsa.Ecdsa_privatekey_static_extension.PrivateKey_static_extension) @:using(go._internal.crypto.ecdsa.Ecdsa_privatekey_static_extension.PrivateKey_static_extension) class PrivateKey {
    @:embedded
    public var publicKey : go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey = ({} : go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey);
    public var d : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public function new(?publicKey:go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey, ?d:go.Ref<go._internal.math.big.Big_int_.Int_>) {
        if (publicKey != null) this.publicKey = publicKey;
        if (d != null) this.d = d;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "publicKey", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }, optional : false }, { name : "d", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }])));
    public var add(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_add():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check31 (this.publicKey ?? throw "null pointer dereference").add;
    public var double(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_double():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check31 (this.publicKey ?? throw "null pointer dereference").double;
    public var isOnCurve(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isOnCurve():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> Bool return @:check31 (this.publicKey ?? throw "null pointer dereference").isOnCurve;
    public var params(get, never) : () -> go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_params():() -> go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams> return @:check31 (this.publicKey ?? throw "null pointer dereference").params;
    public var scalarBaseMult(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_scalarBaseMult():go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check31 (this.publicKey ?? throw "null pointer dereference").scalarBaseMult;
    public var scalarMult(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_scalarMult():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check31 (this.publicKey ?? throw "null pointer dereference").scalarMult;
    public function __copy__() {
        return new PrivateKey(publicKey, d);
    }
}
