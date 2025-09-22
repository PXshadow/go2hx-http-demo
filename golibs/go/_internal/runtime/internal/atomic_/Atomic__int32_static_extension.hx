package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Int32_asInterface) class Int32_static_extension {
    @:keep
    @:tdfield
    static public function add( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32>, _delta:go.GoInt32):go.GoInt32 {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L56"
        return go._internal.runtime.internal.atomic_.Atomic__xaddint32.xaddint32(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value), _delta);
    }
    @:keep
    @:tdfield
    static public function swap( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32>, _new_:go.GoInt32):go.GoInt32 {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L45"
        return go._internal.runtime.internal.atomic_.Atomic__xchgint32.xchgint32(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value), _new_);
    }
    @:keep
    @:tdfield
    static public function compareAndSwap( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32>, _old:go.GoInt32, _new_:go.GoInt32):Bool {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L37"
        return go._internal.runtime.internal.atomic_.Atomic__casint32.casint32(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value), _old, _new_);
    }
    @:keep
    @:tdfield
    static public function store( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32>, _value:go.GoInt32):Void {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L28"
        go._internal.runtime.internal.atomic_.Atomic__storeint32.storeint32(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function load( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32>):go.GoInt32 {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int32.Int32> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L21"
        return go._internal.runtime.internal.atomic_.Atomic__loadint32.loadint32(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value));
    }
}
