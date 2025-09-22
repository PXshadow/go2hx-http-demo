package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
class T_nfkcTrie_asInterface {
    @:keep
    public dynamic function _lookupValue(_n:go.GoUInt32, _b:go.GoUInt8):go.GoUInt16 return @:_0 __self__.value._lookupValue(_n, _b);
    @:keep
    public dynamic function _lookupStringUnsafe(_s:go.GoString):go.GoUInt16 return @:_0 __self__.value._lookupStringUnsafe(_s);
    @:keep
    public dynamic function _lookupString(_s:go.GoString):{ var _0 : go.GoUInt16; var _1 : go.GoInt; } return @:_0 __self__.value._lookupString(_s);
    @:keep
    public dynamic function _lookupUnsafe(_s:go.Slice<go.GoUInt8>):go.GoUInt16 return @:_0 __self__.value._lookupUnsafe(_s);
    @:keep
    public dynamic function _lookup(_s:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt16; var _1 : go.GoInt; } return @:_0 __self__.value._lookup(_s);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.norm.Norm_t_nfkctriepointer.T_nfkcTriePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
