package go._internal.crypto.elliptic;
@:keep class Curve_static_extension {
    @:interfacetypeffun
    static public function scalarBaseMult(t:go._internal.crypto.elliptic.Elliptic_curve.Curve, _k:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return t.scalarBaseMult(_k);
    @:interfacetypeffun
    static public function scalarMult(t:go._internal.crypto.elliptic.Elliptic_curve.Curve, _x1:go.Ref<go._internal.math.big.Big_int_.Int_>, _y1:go.Ref<go._internal.math.big.Big_int_.Int_>, _k:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return t.scalarMult(_x1, _y1, _k);
    @:interfacetypeffun
    static public function double(t:go._internal.crypto.elliptic.Elliptic_curve.Curve, _x1:go.Ref<go._internal.math.big.Big_int_.Int_>, _y1:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return t.double(_x1, _y1);
    @:interfacetypeffun
    static public function add(t:go._internal.crypto.elliptic.Elliptic_curve.Curve, _x1:go.Ref<go._internal.math.big.Big_int_.Int_>, _y1:go.Ref<go._internal.math.big.Big_int_.Int_>, _x2:go.Ref<go._internal.math.big.Big_int_.Int_>, _y2:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return t.add(_x1, _y1, _x2, _y2);
    @:interfacetypeffun
    static public function isOnCurve(t:go._internal.crypto.elliptic.Elliptic_curve.Curve, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool return t.isOnCurve(_x, _y);
    @:interfacetypeffun
    static public function params(t:go._internal.crypto.elliptic.Elliptic_curve.Curve):go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams> return t.params();
}
