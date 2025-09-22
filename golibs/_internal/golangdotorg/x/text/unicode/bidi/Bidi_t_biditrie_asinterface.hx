package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
class T_bidiTrie_asInterface {
    @:keep
    public dynamic function _lookupValue(_n:go.GoUInt32, _b:go.GoUInt8):go.GoUInt8 return @:_0 __self__.value._lookupValue(_n, _b);
    @:keep
    public dynamic function _lookupStringUnsafe(_s:go.GoString):go.GoUInt8 return @:_0 __self__.value._lookupStringUnsafe(_s);
    @:keep
    public dynamic function _lookupString(_s:go.GoString):{ var _0 : go.GoUInt8; var _1 : go.GoInt; } return @:_0 __self__.value._lookupString(_s);
    @:keep
    public dynamic function _lookupUnsafe(_s:go.Slice<go.GoUInt8>):go.GoUInt8 return @:_0 __self__.value._lookupUnsafe(_s);
    @:keep
    public dynamic function _lookup(_s:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt8; var _1 : go.GoInt; } return @:_0 __self__.value._lookup(_s);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditriepointer.T_bidiTriePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
