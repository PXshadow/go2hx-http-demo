package go._internal.io;
import go._internal.errors.Errors;
class SectionReader_asInterface {
    @:keep
    public dynamic function size():go.GoInt64 return @:_0 __self__.value.size();
    @:keep
    public dynamic function readAt(_p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.readAt(_p, _off);
    @:keep
    public dynamic function seek(_offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.seek(_offset, _whence);
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.io.Io_sectionreaderpointer.SectionReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
