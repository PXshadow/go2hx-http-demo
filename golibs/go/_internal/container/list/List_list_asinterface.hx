package go._internal.container.list;
class List_asInterface {
    @:keep
    public dynamic function pushFrontList(_other:go.Ref<go._internal.container.list.List_list.List>):Void @:_0 __self__.value.pushFrontList(_other);
    @:keep
    public dynamic function pushBackList(_other:go.Ref<go._internal.container.list.List_list.List>):Void @:_0 __self__.value.pushBackList(_other);
    @:keep
    public dynamic function moveAfter(_e:go.Ref<go._internal.container.list.List_element.Element>, _mark:go.Ref<go._internal.container.list.List_element.Element>):Void @:_0 __self__.value.moveAfter(_e, _mark);
    @:keep
    public dynamic function moveBefore(_e:go.Ref<go._internal.container.list.List_element.Element>, _mark:go.Ref<go._internal.container.list.List_element.Element>):Void @:_0 __self__.value.moveBefore(_e, _mark);
    @:keep
    public dynamic function moveToBack(_e:go.Ref<go._internal.container.list.List_element.Element>):Void @:_0 __self__.value.moveToBack(_e);
    @:keep
    public dynamic function moveToFront(_e:go.Ref<go._internal.container.list.List_element.Element>):Void @:_0 __self__.value.moveToFront(_e);
    @:keep
    public dynamic function insertAfter(_v:go.AnyInterface, _mark:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value.insertAfter(_v, _mark);
    @:keep
    public dynamic function insertBefore(_v:go.AnyInterface, _mark:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value.insertBefore(_v, _mark);
    @:keep
    public dynamic function pushBack(_v:go.AnyInterface):go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value.pushBack(_v);
    @:keep
    public dynamic function pushFront(_v:go.AnyInterface):go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value.pushFront(_v);
    @:keep
    public dynamic function remove(_e:go.Ref<go._internal.container.list.List_element.Element>):go.AnyInterface return @:_0 __self__.value.remove(_e);
    @:keep
    public dynamic function _move(_e:go.Ref<go._internal.container.list.List_element.Element>, _at:go.Ref<go._internal.container.list.List_element.Element>):Void @:_0 __self__.value._move(_e, _at);
    @:keep
    public dynamic function _remove(_e:go.Ref<go._internal.container.list.List_element.Element>):Void @:_0 __self__.value._remove(_e);
    @:keep
    public dynamic function _insertValue(_v:go.AnyInterface, _at:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value._insertValue(_v, _at);
    @:keep
    public dynamic function _insert(_e:go.Ref<go._internal.container.list.List_element.Element>, _at:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value._insert(_e, _at);
    @:keep
    public dynamic function _lazyInit():Void @:_0 __self__.value._lazyInit();
    @:keep
    public dynamic function back():go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value.back();
    @:keep
    public dynamic function front():go.Ref<go._internal.container.list.List_element.Element> return @:_0 __self__.value.front();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    @:keep
    public dynamic function init():go.Ref<go._internal.container.list.List_list.List> return @:_0 __self__.value.init();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.container.list.List_listpointer.ListPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
