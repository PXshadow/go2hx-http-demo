package _internal.golangdotorg.x.crypto.cryptobyte.asn1;
class Tag_asInterface {
    @:keep
    public dynamic function contextSpecific():_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag return @:_0 __self__.value.contextSpecific();
    @:keep
    public dynamic function constructed():_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag return @:_0 __self__.value.constructed();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tagpointer.TagPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
