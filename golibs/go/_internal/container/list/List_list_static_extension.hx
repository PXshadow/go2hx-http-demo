package go._internal.container.list;
@:keep @:allow(go._internal.container.list.List.List_asInterface) class List_static_extension {
    @:keep
    @:tdfield
    static public function pushFrontList( _l:go.Ref<go._internal.container.list.List_list.List>, _other:go.Ref<go._internal.container.list.List_list.List>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L231"
        _l._lazyInit();
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L232"
        {
            var __tv0 = (_other.len() : go.GoInt), __tv1 = _other.back();
var _e = __tv1, _i = __tv0;
            while ((_i > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L233"
                _l._insertValue((@:checkr _e ?? throw "null pointer dereference").value, (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement })) : go.Ref<go._internal.container.list.List_element.Element>));
                {
                    final __tmp__0 = (_i - (1 : go.GoInt) : go.GoInt);
                    final __tmp__1 = _e.prev();
                    _i = @:binopAssign __tmp__0;
                    _e = @:binopAssign __tmp__1;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function pushBackList( _l:go.Ref<go._internal.container.list.List_list.List>, _other:go.Ref<go._internal.container.list.List_list.List>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L222"
        _l._lazyInit();
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L223"
        {
            var __tv0 = (_other.len() : go.GoInt), __tv1 = _other.front();
var _e = __tv1, _i = __tv0;
            while ((_i > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L224"
                _l._insertValue((@:checkr _e ?? throw "null pointer dereference").value, (@:checkr _l ?? throw "null pointer dereference")._root._prev);
                {
                    final __tmp__0 = (_i - (1 : go.GoInt) : go.GoInt);
                    final __tmp__1 = _e.next();
                    _i = @:binopAssign __tmp__0;
                    _e = @:binopAssign __tmp__1;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function moveAfter( _l:go.Ref<go._internal.container.list.List_list.List>, _e:go.Ref<go._internal.container.list.List_element.Element>, _mark:go.Ref<go._internal.container.list.List_element.Element>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L213"
        if ((((@:checkr _e ?? throw "null pointer dereference")._list != (_l) || _e == (_mark) : Bool) || ((@:checkr _mark ?? throw "null pointer dereference")._list != _l) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L214"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L216"
        _l._move(_e, _mark);
    }
    @:keep
    @:tdfield
    static public function moveBefore( _l:go.Ref<go._internal.container.list.List_list.List>, _e:go.Ref<go._internal.container.list.List_element.Element>, _mark:go.Ref<go._internal.container.list.List_element.Element>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L203"
        if ((((@:checkr _e ?? throw "null pointer dereference")._list != (_l) || _e == (_mark) : Bool) || ((@:checkr _mark ?? throw "null pointer dereference")._list != _l) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L204"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L206"
        _l._move(_e, (@:checkr _mark ?? throw "null pointer dereference")._prev);
    }
    @:keep
    @:tdfield
    static public function moveToBack( _l:go.Ref<go._internal.container.list.List_list.List>, _e:go.Ref<go._internal.container.list.List_element.Element>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L192"
        if ((((@:checkr _e ?? throw "null pointer dereference")._list != _l) || ((@:checkr _l ?? throw "null pointer dereference")._root._prev == _e) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L193"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L196"
        _l._move(_e, (@:checkr _l ?? throw "null pointer dereference")._root._prev);
    }
    @:keep
    @:tdfield
    static public function moveToFront( _l:go.Ref<go._internal.container.list.List_list.List>, _e:go.Ref<go._internal.container.list.List_element.Element>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L181"
        if ((((@:checkr _e ?? throw "null pointer dereference")._list != _l) || ((@:checkr _l ?? throw "null pointer dereference")._root._next == _e) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L182"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L185"
        _l._move(_e, (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement })) : go.Ref<go._internal.container.list.List_element.Element>));
    }
    @:keep
    @:tdfield
    static public function insertAfter( _l:go.Ref<go._internal.container.list.List_list.List>, _v:go.AnyInterface, _mark:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L170"
        if ((@:checkr _mark ?? throw "null pointer dereference")._list != (_l)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L171"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L174"
        return _l._insertValue(_v, _mark);
    }
    @:keep
    @:tdfield
    static public function insertBefore( _l:go.Ref<go._internal.container.list.List_list.List>, _v:go.AnyInterface, _mark:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L159"
        if ((@:checkr _mark ?? throw "null pointer dereference")._list != (_l)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L160"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L163"
        return _l._insertValue(_v, (@:checkr _mark ?? throw "null pointer dereference")._prev);
    }
    @:keep
    @:tdfield
    static public function pushBack( _l:go.Ref<go._internal.container.list.List_list.List>, _v:go.AnyInterface):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L151"
        _l._lazyInit();
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L152"
        return _l._insertValue(_v, (@:checkr _l ?? throw "null pointer dereference")._root._prev);
    }
    @:keep
    @:tdfield
    static public function pushFront( _l:go.Ref<go._internal.container.list.List_list.List>, _v:go.AnyInterface):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L145"
        _l._lazyInit();
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L146"
        return _l._insertValue(_v, (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement })) : go.Ref<go._internal.container.list.List_element.Element>));
    }
    @:keep
    @:tdfield
    static public function remove( _l:go.Ref<go._internal.container.list.List_list.List>, _e:go.Ref<go._internal.container.list.List_element.Element>):go.AnyInterface {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L135"
        if ((@:checkr _e ?? throw "null pointer dereference")._list == (_l)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L138"
            _l._remove(_e);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L140"
        return (@:checkr _e ?? throw "null pointer dereference").value;
    }
    @:keep
    @:tdfield
    static public function _move( _l:go.Ref<go._internal.container.list.List_list.List>, _e:go.Ref<go._internal.container.list.List_element.Element>, _at:go.Ref<go._internal.container.list.List_element.Element>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L119"
        if (_e == (_at)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L120"
            return;
        };
        (@:checkr (@:checkr _e ?? throw "null pointer dereference")._prev ?? throw "null pointer dereference")._next = (@:checkr _e ?? throw "null pointer dereference")._next;
        (@:checkr (@:checkr _e ?? throw "null pointer dereference")._next ?? throw "null pointer dereference")._prev = (@:checkr _e ?? throw "null pointer dereference")._prev;
        (@:checkr _e ?? throw "null pointer dereference")._prev = _at;
        (@:checkr _e ?? throw "null pointer dereference")._next = (@:checkr _at ?? throw "null pointer dereference")._next;
        (@:checkr (@:checkr _e ?? throw "null pointer dereference")._prev ?? throw "null pointer dereference")._next = _e;
        (@:checkr (@:checkr _e ?? throw "null pointer dereference")._next ?? throw "null pointer dereference")._prev = _e;
    }
    @:keep
    @:tdfield
    static public function _remove( _l:go.Ref<go._internal.container.list.List_list.List>, _e:go.Ref<go._internal.container.list.List_element.Element>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        (@:checkr (@:checkr _e ?? throw "null pointer dereference")._prev ?? throw "null pointer dereference")._next = (@:checkr _e ?? throw "null pointer dereference")._next;
        (@:checkr (@:checkr _e ?? throw "null pointer dereference")._next ?? throw "null pointer dereference")._prev = (@:checkr _e ?? throw "null pointer dereference")._prev;
        (@:checkr _e ?? throw "null pointer dereference")._next = null;
        (@:checkr _e ?? throw "null pointer dereference")._prev = null;
        (@:checkr _e ?? throw "null pointer dereference")._list = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L114"
        (@:checkr _l ?? throw "null pointer dereference")._len--;
    }
    @:keep
    @:tdfield
    static public function _insertValue( _l:go.Ref<go._internal.container.list.List_list.List>, _v:go.AnyInterface, _at:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L104"
        return _l._insert((go.Go.setRef(({ value : _v } : go._internal.container.list.List_element.Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement })) : go.Ref<go._internal.container.list.List_element.Element>), _at);
    }
    @:keep
    @:tdfield
    static public function _insert( _l:go.Ref<go._internal.container.list.List_list.List>, _e:go.Ref<go._internal.container.list.List_element.Element>, _at:go.Ref<go._internal.container.list.List_element.Element>):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        (@:checkr _e ?? throw "null pointer dereference")._prev = _at;
        (@:checkr _e ?? throw "null pointer dereference")._next = (@:checkr _at ?? throw "null pointer dereference")._next;
        (@:checkr (@:checkr _e ?? throw "null pointer dereference")._prev ?? throw "null pointer dereference")._next = _e;
        (@:checkr (@:checkr _e ?? throw "null pointer dereference")._next ?? throw "null pointer dereference")._prev = _e;
        (@:checkr _e ?? throw "null pointer dereference")._list = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L98"
        (@:checkr _l ?? throw "null pointer dereference")._len++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L99"
        return _e;
    }
    @:keep
    @:tdfield
    static public function _lazyInit( _l:go.Ref<go._internal.container.list.List_list.List>):Void {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L86"
        if (({
            final value = (@:checkr _l ?? throw "null pointer dereference")._root._next;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L87"
            _l.init();
        };
    }
    @:keep
    @:tdfield
    static public function back( _l:go.Ref<go._internal.container.list.List_list.List>):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L78"
        if ((@:checkr _l ?? throw "null pointer dereference")._len == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L79"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L81"
        return (@:checkr _l ?? throw "null pointer dereference")._root._prev;
    }
    @:keep
    @:tdfield
    static public function front( _l:go.Ref<go._internal.container.list.List_list.List>):go.Ref<go._internal.container.list.List_element.Element> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L70"
        if ((@:checkr _l ?? throw "null pointer dereference")._len == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L71"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L73"
        return (@:checkr _l ?? throw "null pointer dereference")._root._next;
    }
    @:keep
    @:tdfield
    static public function len( _l:go.Ref<go._internal.container.list.List_list.List>):go.GoInt {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L66"
        return (@:checkr _l ?? throw "null pointer dereference")._len;
    }
    @:keep
    @:tdfield
    static public function init( _l:go.Ref<go._internal.container.list.List_list.List>):go.Ref<go._internal.container.list.List_list.List> {
        @:recv var _l:go.Ref<go._internal.container.list.List_list.List> = _l;
        (@:checkr _l ?? throw "null pointer dereference")._root._next = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement })) : go.Ref<go._internal.container.list.List_element.Element>);
        (@:checkr _l ?? throw "null pointer dereference")._root._prev = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement })) : go.Ref<go._internal.container.list.List_element.Element>);
        (@:checkr _l ?? throw "null pointer dereference")._len = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/container/list/list.go#L58"
        return _l;
    }
}
