package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
class T_chain_asInterface {
    @:keep
    public dynamic function transform(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.transform(_dst, _src, _atEOF);
    @:keep
    public dynamic function reset():Void @:_0 __self__.value.reset();
    @:keep
    public dynamic function _fatalError(_errIndex:go.GoInt, _err:go.Error):Void @:_0 __self__.value._fatalError(_errIndex, _err);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.transform.Transform_t_chainpointer.T_chainPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
