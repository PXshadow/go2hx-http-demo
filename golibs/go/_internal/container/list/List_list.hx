package go._internal.container.list;
@:structInit @:using(go._internal.container.list.List_list_static_extension.List_static_extension) @:using(go._internal.container.list.List_list_static_extension.List_static_extension) class List {
    public var _root : go._internal.container.list.List_element.Element = ({} : go._internal.container.list.List_element.Element);
    public var _len : go.GoInt = 0;
    public function new(?_root:go._internal.container.list.List_element.Element, ?_len:go.GoInt) {
        if (_root != null) this._root = _root;
        if (_len != null) this._len = _len;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_root", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement }, optional : false }, { name : "_len", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new List(_root, _len);
    }
}
