package go._internal.container.list;
class Element_asInterface {
    @:keep
    public dynamic function prev():go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value.prev();
    @:keep
    public dynamic function next():go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value.next();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.container.list.List_elementpointer.ElementPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
