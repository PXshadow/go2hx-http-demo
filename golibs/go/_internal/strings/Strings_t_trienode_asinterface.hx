package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
class T_trieNode_asInterface {
    @:keep
    public dynamic function _add(_key:go.GoString, _val:go.GoString, _priority:go.GoInt, _r:go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer>):Void @:_0 __self__.value._add(_key, _val, _priority, _r);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.strings.Strings_t_trienodepointer.T_trieNodePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
