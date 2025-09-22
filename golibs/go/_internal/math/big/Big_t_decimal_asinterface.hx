package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
class T_decimal_asInterface {
    @:keep
    public dynamic function _roundDown(_n:go.GoInt):Void @:_0 __self__.value._roundDown(_n);
    @:keep
    public dynamic function _roundUp(_n:go.GoInt):Void @:_0 __self__.value._roundUp(_n);
    @:keep
    public dynamic function _round(_n:go.GoInt):Void @:_0 __self__.value._round(_n);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function _init(_m:go._internal.math.big.Big_t_nat.T_nat, _shift:go.GoInt):Void @:_0 __self__.value._init(_m, _shift);
    @:keep
    public dynamic function _at(_i:go.GoInt):go.GoUInt8 return @:_0 __self__.value._at(_i);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.big.Big_t_decimalpointer.T_decimalPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
