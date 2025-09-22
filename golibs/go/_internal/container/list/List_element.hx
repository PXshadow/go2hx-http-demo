package go._internal.container.list;
@:structInit @:using(go._internal.container.list.List_element_static_extension.Element_static_extension) @:using(go._internal.container.list.List_element_static_extension.Element_static_extension) class Element {
    public var _next : go.Ref<go._internal.container.list.List_element.Element> = (null : go.Ref<go._internal.container.list.List_element.Element>);
    public var _prev : go.Ref<go._internal.container.list.List_element.Element> = (null : go.Ref<go._internal.container.list.List_element.Element>);
    public var _list : go.Ref<go._internal.container.list.List_list.List> = (null : go.Ref<go._internal.container.list.List_list.List>);
    public var value : go.AnyInterface = (null : go.AnyInterface);
    public function new(?_next:go.Ref<go._internal.container.list.List_element.Element>, ?_prev:go.Ref<go._internal.container.list.List_element.Element>, ?_list:go.Ref<go._internal.container.list.List_list.List>, ?value:go.AnyInterface) {
        if (_next != null) this._next = _next;
        if (_prev != null) this._prev = _prev;
        if (_list != null) this._list = _list;
        if (value != null) this.value = value;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_next", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement }) }, optional : false }, { name : "_prev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement }) }, optional : false }, { name : "_list", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_listdotlist.__type__godot_internaldotcontainerdotlistdotList_listdotList }) }, optional : false }, { name : "value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }])));
    public function __copy__() {
        return new Element(_next, _prev, _list, value);
    }
}
