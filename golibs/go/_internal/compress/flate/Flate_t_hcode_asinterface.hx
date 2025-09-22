package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
class T_hcode_asInterface {
    @:keep
    public dynamic function _set(_code:go.GoUInt16, _length:go.GoUInt16):Void @:_0 __self__.value._set(_code, _length);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.flate.Flate_t_hcodepointer.T_hcodePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
