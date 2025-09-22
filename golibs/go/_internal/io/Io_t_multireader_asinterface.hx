package go._internal.io;
import go._internal.errors.Errors;
class T_multiReader_asInterface {
    @:keep
    public dynamic function _writeToWithBuffer(_w:go._internal.io.Io_writer.Writer, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value._writeToWithBuffer(_w, _buf);
    @:keep
    public dynamic function writeTo(_w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.writeTo(_w);
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.io.Io_t_multireaderpointer.T_multiReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
