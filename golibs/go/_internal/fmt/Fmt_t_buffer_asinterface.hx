package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
class T_buffer_asInterface {
    @:keep
    public dynamic function _writeRune(_r:go.GoInt32):Void @:_0 __self__.value._writeRune(_r);
    @:keep
    public dynamic function _writeByte(_c:go.GoUInt8):Void @:_0 __self__.value._writeByte(_c);
    @:keep
    public dynamic function _writeString(_s:go.GoString):Void @:_0 __self__.value._writeString(_s);
    @:keep
    public dynamic function _write(_p:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._write(_p);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.fmt.Fmt_t_bufferpointer.T_bufferPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
