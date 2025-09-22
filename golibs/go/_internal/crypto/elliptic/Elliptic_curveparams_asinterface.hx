package go._internal.crypto.elliptic;
class CurveParams_asInterface {
    @:keep
    public dynamic function scalarBaseMult(_k:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.scalarBaseMult(_k);
    @:keep
    public dynamic function scalarMult(bx:go.Ref<go._internal.math.big.Big_int_.Int_>, by:go.Ref<go._internal.math.big.Big_int_.Int_>, _k:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.scalarMult(bx, by, _k);
    @:keep
    public dynamic function double(_x1:go.Ref<go._internal.math.big.Big_int_.Int_>, _y1:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.double(_x1, _y1);
    @:keep
    public dynamic function add(_x1:go.Ref<go._internal.math.big.Big_int_.Int_>, _y1:go.Ref<go._internal.math.big.Big_int_.Int_>, _x2:go.Ref<go._internal.math.big.Big_int_.Int_>, _y2:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.add(_x1, _y1, _x2, _y2);
    @:keep
    public dynamic function isOnCurve(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool return @:_0 __self__.value.isOnCurve(_x, _y);
    @:keep
    public dynamic function params():go.Ref<go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams> return @:_0 __self__.value.params();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.elliptic.Elliptic_curveparamspointer.CurveParamsPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
