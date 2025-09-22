package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Uintptr_asInterface) class Uintptr_static_extension {
    @:keep
    @:tdfield
    static public function add( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr>, _delta:go.GoUIntptr):go.GoUIntptr {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L420"
        return go._internal.runtime.internal.atomic_.Atomic__xadduintptr.xadduintptr(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _delta);
    }
    @:keep
    @:tdfield
    static public function swap( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr>, _value:go.GoUIntptr):go.GoUIntptr {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L409"
        return go._internal.runtime.internal.atomic_.Atomic__xchguintptr.xchguintptr(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function compareAndSwap( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr>, _old:go.GoUIntptr, _new_:go.GoUIntptr):Bool {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L401"
        return go._internal.runtime.internal.atomic_.Atomic__casuintptr.casuintptr(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _old, _new_);
    }
    @:keep
    @:tdfield
    static public function storeRelease( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr>, _value:go.GoUIntptr):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L392"
        go._internal.runtime.internal.atomic_.Atomic__storereluintptr.storeReluintptr(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function store( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr>, _value:go.GoUIntptr):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L379"
        go._internal.runtime.internal.atomic_.Atomic__storeuintptr.storeuintptr(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function loadAcquire( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr>):go.GoUIntptr {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L372"
        return go._internal.runtime.internal.atomic_.Atomic__loadacquintptr.loadAcquintptr(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value));
    }
    @:keep
    @:tdfield
    static public function load( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr>):go.GoUIntptr {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L359"
        return go._internal.runtime.internal.atomic_.Atomic__loaduintptr.loaduintptr(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value));
    }
}
