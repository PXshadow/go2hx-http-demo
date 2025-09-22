package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
class Properties_asInterface {
    @:keep
    public dynamic function _reverseBracket(_r:go.GoInt32):go.GoInt32 return @:_0 __self__.value._reverseBracket(_r);
    @:keep
    public dynamic function isOpeningBracket():Bool return @:_0 __self__.value.isOpeningBracket();
    @:keep
    public dynamic function isBracket():Bool return @:_0 __self__.value.isBracket();
    @:keep
    public dynamic function class_():_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ return @:_0 __self__.value.class_();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.bidi.Bidi_propertiespointer.PropertiesPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
