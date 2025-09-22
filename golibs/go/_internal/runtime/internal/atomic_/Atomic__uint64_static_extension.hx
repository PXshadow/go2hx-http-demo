package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Uint64_asInterface) class Uint64_static_extension {
    @:keep
    @:tdfield
    static public function storeRelease( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64>, _value:go.GoUInt64):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types_64bit.go#L32"
        go._internal.runtime.internal.atomic_.Atomic__storerel64.storeRel64(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function loadAcquire( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64>):go.GoUInt64 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types_64bit.go#L19"
        return go._internal.runtime.internal.atomic_.Atomic__loadacq64.loadAcq64(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value));
    }
    @:keep
    @:tdfield
    static public function add( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64>, _delta:go.GoInt64):go.GoUInt64 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L344"
        return go._internal.runtime.internal.atomic_.Atomic__xadd64.xadd64(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _delta);
    }
    @:keep
    @:tdfield
    static public function swap( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64>, _value:go.GoUInt64):go.GoUInt64 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L333"
        return go._internal.runtime.internal.atomic_.Atomic__xchg64.xchg64(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function compareAndSwap( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64>, _old:go.GoUInt64, _new_:go.GoUInt64):Bool {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L325"
        return go._internal.runtime.internal.atomic_.Atomic__cas64.cas64(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _old, _new_);
    }
    @:keep
    @:tdfield
    static public function store( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64>, _value:go.GoUInt64):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L316"
        go._internal.runtime.internal.atomic_.Atomic__store64.store64(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function load( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64>):go.GoUInt64 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L309"
        return go._internal.runtime.internal.atomic_.Atomic__load64.load64(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value));
    }
}
