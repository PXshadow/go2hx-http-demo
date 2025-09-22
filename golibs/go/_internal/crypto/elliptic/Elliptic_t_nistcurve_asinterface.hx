package go._internal.crypto.elliptic;
class T_nistCurve_asInterface<Point> {
    public var unmarshalCompressed__tp__0 : (_data:go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    public var unmarshal__tp__0 : (_data:go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    public var combinedMult__tp__0 : (px:go.Ref<go._internal.math.big.Big_int_.Int_>, py:go.Ref<go._internal.math.big.Big_int_.Int_>, _s1:go.Slice<go.GoUInt8>, _s2:go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    public var scalarBaseMult__tp__0 : (_scalar:go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    public var scalarMult__tp__0 : (bx:go.Ref<go._internal.math.big.Big_int_.Int_>, by:go.Ref<go._internal.math.big.Big_int_.Int_>, _scalar:go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    public var double__tp__0 : (_x1:go.Ref<go._internal.math.big.Big_int_.Int_>, _y1:go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    public var add__tp__0 : (_x1:go.Ref<go._internal.math.big.Big_int_.Int_>, _y1:go.Ref<go._internal.math.big.Big_int_.Int_>, _x2:go.Ref<go._internal.math.big.Big_int_.Int_>, _y2:go.Ref<go._internal.math.big.Big_int_.Int_>) -> { var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; };
    public var isOnCurve__tp__0 : (_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>) -> Bool;
    public var params__tp__0 : () -> go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams>;
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.elliptic.Elliptic_t_nistcurvepointer.T_nistCurvePointer<Point>;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
