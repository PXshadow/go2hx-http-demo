package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Uint32_asInterface) class Uint32_static_extension {
    @:keep
    @:tdfield
    static public function add( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>, _delta:go.GoInt32):go.GoUInt32 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L291"
        return go._internal.runtime.internal.atomic_.Atomic__xadd.xadd(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _delta);
    }
    @:keep
    @:tdfield
    static public function or( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>, _value:go.GoUInt32):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L280"
        go._internal.runtime.internal.atomic_.Atomic__or.or(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function and( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>, _value:go.GoUInt32):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L269"
        go._internal.runtime.internal.atomic_.Atomic__and.and(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function swap( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>, _value:go.GoUInt32):go.GoUInt32 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L258"
        return go._internal.runtime.internal.atomic_.Atomic__xchg.xchg(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function compareAndSwapRelease( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>, _old:go.GoUInt32, _new_:go.GoUInt32):Bool {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L250"
        return go._internal.runtime.internal.atomic_.Atomic__casrel.casRel(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _old, _new_);
    }
    @:keep
    @:tdfield
    static public function compareAndSwap( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>, _old:go.GoUInt32, _new_:go.GoUInt32):Bool {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L236"
        return go._internal.runtime.internal.atomic_.Atomic__cas.cas(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _old, _new_);
    }
    @:keep
    @:tdfield
    static public function storeRelease( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>, _value:go.GoUInt32):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L227"
        go._internal.runtime.internal.atomic_.Atomic__storerel.storeRel(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function store( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>, _value:go.GoUInt32):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L214"
        go._internal.runtime.internal.atomic_.Atomic__store.store(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function loadAcquire( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>):go.GoUInt32 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L207"
        return go._internal.runtime.internal.atomic_.Atomic__loadacq.loadAcq(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value));
    }
    @:keep
    @:tdfield
    static public function load( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32>):go.GoUInt32 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L194"
        return go._internal.runtime.internal.atomic_.Atomic__load.load(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value));
    }
}
