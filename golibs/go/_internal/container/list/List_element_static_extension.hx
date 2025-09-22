package go._internal.container.list;
@:keep @:allow(go._internal.container.list.List.Element_asInterface) class Element_static_extension {
    @:keep
    @:tdfield
    static public function prev( _e:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _e:go.Ref<go._internal.container.list.List_element.Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L40"
        {
            var _p = (@:checkr _e ?? throw "null pointer dereference")._prev;
            if ((({
                final value = (@:checkr _e ?? throw "null pointer dereference")._list;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (_p != (go.Go.setRef((@:checkr (@:checkr _e ?? throw "null pointer dereference")._list ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement })) : go.Ref<go._internal.container.list.List_element.Element>)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L41"
                return _p;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L43"
        return null;
    }
    @:keep
    @:tdfield
    static public function next( _e:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _e:go.Ref<go._internal.container.list.List_element.Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L32"
        {
            var _p = (@:checkr _e ?? throw "null pointer dereference")._next;
            if ((({
                final value = (@:checkr _e ?? throw "null pointer dereference")._list;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (_p != (go.Go.setRef((@:checkr (@:checkr _e ?? throw "null pointer dereference")._list ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement })) : go.Ref<go._internal.container.list.List_element.Element>)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L33"
                return _p;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L35"
        return null;
    }
}
