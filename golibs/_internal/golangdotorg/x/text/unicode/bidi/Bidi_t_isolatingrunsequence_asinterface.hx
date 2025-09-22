package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
class T_isolatingRunSequence_asInterface {
    @:keep
    public dynamic function _assertOnly(_codes:haxe.Rest<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):Void @:_0 __self__.value._assertOnly(..._codes);
    @:keep
    public dynamic function _findRunLimit(_index:go.GoInt, _validSet:haxe.Rest<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):go.GoInt return @:_0 __self__.value._findRunLimit(_index, ..._validSet);
    @:keep
    public dynamic function _applyLevelsAndTypes():Void @:_0 __self__.value._applyLevelsAndTypes();
    @:keep
    public dynamic function _resolveImplicitLevels():Void @:_0 __self__.value._resolveImplicitLevels();
    @:keep
    public dynamic function _resolveNeutralTypes():Void @:_0 __self__.value._resolveNeutralTypes();
    @:keep
    public dynamic function _resolveWeakTypes():Void @:_0 __self__.value._resolveWeakTypes();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequencepointer.T_isolatingRunSequencePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
