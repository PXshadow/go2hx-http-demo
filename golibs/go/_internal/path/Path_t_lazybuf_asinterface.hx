package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
class T_lazybuf_asInterface {
    @:keep
    public dynamic function _string():go.GoString return @:_0 __self__.value._string();
    @:keep
    public dynamic function _append(_c:go.GoUInt8):Void @:_0 __self__.value._append(_c);
    @:keep
    public dynamic function _index(_i:go.GoInt):go.GoUInt8 return @:_0 __self__.value._index(_i);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.path.Path_t_lazybufpointer.T_lazybufPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
