package go._internal.crypto.ecdsa;
@:structInit @:using(go._internal.crypto.ecdsa.Ecdsa_publickey_static_extension.PublicKey_static_extension) @:using(go._internal.crypto.ecdsa.Ecdsa_publickey_static_extension.PublicKey_static_extension) class PublicKey {
    @:embedded
    public var curve : go._internal.crypto.elliptic.Elliptic_curve.Curve = (null : go._internal.crypto.elliptic.Elliptic_curve.Curve);
    public var x : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var y : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public function new(?curve:go._internal.crypto.elliptic.Elliptic_curve.Curve, ?x:go.Ref<go._internal.math.big.Big_int_.Int_>, ?y:go.Ref<go._internal.math.big.Big_int_.Int_>) {
        if (curve != null) this.curve = curve;
        if (x != null) this.x = x;
        if (y != null) this.y = y;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "curve", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve }, optional : false }, { name : "x", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "y", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }])));
    public var add(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_add():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check31 (this.curve ?? throw "null pointer dereference").add;
    public var double(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_double():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check31 (this.curve ?? throw "null pointer dereference").double;
    public var isOnCurve(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isOnCurve():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> Bool return @:check31 (this.curve ?? throw "null pointer dereference").isOnCurve;
    public var params(get, never) : () -> go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_params():() -> go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams> return @:check31 (this.curve ?? throw "null pointer dereference").params;
    public var scalarBaseMult(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_scalarBaseMult():go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check31 (this.curve ?? throw "null pointer dereference").scalarBaseMult;
    public var scalarMult(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_scalarMult():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check31 (this.curve ?? throw "null pointer dereference").scalarMult;
    public function __copy__() {
        return new PublicKey(curve, x, y);
    }
}
