package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
class T_decimal_asInterface {
    @:keep
    public dynamic function roundedInteger():go.GoUInt64 return @:_0 __self__.value.roundedInteger();
    @:keep
    public dynamic function roundUp(_nd:go.GoInt):Void @:_0 __self__.value.roundUp(_nd);
    @:keep
    public dynamic function roundDown(_nd:go.GoInt):Void @:_0 __self__.value.roundDown(_nd);
    @:keep
    public dynamic function round(_nd:go.GoInt):Void @:_0 __self__.value.round(_nd);
    @:keep
    public dynamic function shift(_k:go.GoInt):Void @:_0 __self__.value.shift(_k);
    @:keep
    public dynamic function assign(_v:go.GoUInt64):Void @:_0 __self__.value.assign(_v);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function _floatBits(_flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>):{ var _0 : go.GoUInt64; var _1 : Bool; } return @:_0 __self__.value._floatBits(_flt);
    @:keep
    public dynamic function _set(_s:go.GoString):Bool return @:_0 __self__.value._set(_s);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.strconv.Strconv_t_decimalpointer.T_decimalPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
