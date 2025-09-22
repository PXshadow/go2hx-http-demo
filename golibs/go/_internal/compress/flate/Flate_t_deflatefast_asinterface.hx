package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
class T_deflateFast_asInterface {
    @:keep
    public dynamic function _shiftOffsets():Void @:_0 __self__.value._shiftOffsets();
    @:keep
    public dynamic function _reset():Void @:_0 __self__.value._reset();
    @:keep
    public dynamic function _matchLen(_s:go.GoInt32, _t:go.GoInt32, _src:go.Slice<go.GoUInt8>):go.GoInt32 return @:_0 __self__.value._matchLen(_s, _t, _src);
    @:keep
    public dynamic function _encode(_dst:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _src:go.Slice<go.GoUInt8>):go.Slice<go._internal.compress.flate.Flate_t_token.T_token> return @:_0 __self__.value._encode(_dst, _src);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.flate.Flate_t_deflatefastpointer.T_deflateFastPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
