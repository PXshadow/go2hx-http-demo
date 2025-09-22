package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
class T_newlineFilteringReader_asInterface {
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.encoding.base64.Base64_t_newlinefilteringreaderpointer.T_newlineFilteringReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
