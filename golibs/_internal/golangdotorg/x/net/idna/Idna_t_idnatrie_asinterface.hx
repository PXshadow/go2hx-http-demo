package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
class T_idnaTrie_asInterface {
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
    var __self__ : _internal.golangdotorg.x.net.idna.Idna_t_idnatriepointer.T_idnaTriePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
