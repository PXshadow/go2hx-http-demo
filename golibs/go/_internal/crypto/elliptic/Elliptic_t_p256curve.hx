package go._internal.crypto.elliptic;
@:structInit @:using(go._internal.crypto.elliptic.Elliptic_t_p256curve_static_extension.T_p256Curve_static_extension) @:using(go._internal.crypto.elliptic.Elliptic_t_p256curve_static_extension.T_p256Curve_static_extension) class T_p256Curve {
    @:embedded
    public var _nistCurve : go._internal.crypto.elliptic.Elliptic_t_nistcurve.T_nistCurve<go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>> = ({} : go._internal.crypto.elliptic.Elliptic_t_nistcurve.T_nistCurve<go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>>);
    public function new(?_nistCurve:go._internal.crypto.elliptic.Elliptic_t_nistcurve.T_nistCurve<go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>>) {
        if (_nistCurve != null) this._nistCurve = _nistCurve;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_nistCurve", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_t_nistcurvedott_nistcurve.__type__godot_internaldotcryptodotellipticdotElliptic_t_nistcurvedotT_nistCurve }, optional : false }])));
    public var add(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_add():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check32 this._nistCurve.add;
    public var combinedMult(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_combinedMult():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check32 this._nistCurve.combinedMult;
    public var double(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_double():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check32 this._nistCurve.double;
    public var isOnCurve(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isOnCurve():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> Bool return @:check32 this._nistCurve.isOnCurve;
    public var params(get, never) : () -> go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_params():() -> go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams> return @:check32 this._nistCurve.params;
    public var scalarBaseMult(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_scalarBaseMult():go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check32 this._nistCurve.scalarBaseMult;
    public var scalarMult(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_scalarMult():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>, go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check32 this._nistCurve.scalarMult;
    public var unmarshal(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unmarshal():go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check32 this._nistCurve.unmarshal;
    public var unmarshalCompressed(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unmarshalCompressed():go.Slice<go.GoUInt8> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check32 this._nistCurve.unmarshalCompressed;
    public var _normalizeScalar(get, never) : go.Slice<go.GoUInt8> -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__normalizeScalar():go.Slice<go.GoUInt8> -> go.Slice<go.GoUInt8> return @:check32 this._nistCurve._normalizeScalar;
    public var _pointFromAffine(get, never) : (go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__pointFromAffine():(go.Ref<go._internal.math.big.Big_int_.Int_>, go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>; var _1 : go.Error; } return @:check32 this._nistCurve._pointFromAffine;
    public var _pointToAffine(get, never) : go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__pointToAffine():go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:check32 this._nistCurve._pointToAffine;
    public function __copy__() {
        return new T_p256Curve(_nistCurve);
    }
}
