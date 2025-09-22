package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Int64__asInterface) class Int64__static_extension {
    @:keep
    @:tdfield
    static public function add( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_>, _delta:go.GoInt64):go.GoInt64 {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L109"
        return go._internal.runtime.internal.atomic_.Atomic__xaddint64.xaddint64(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value), _delta);
    }
    @:keep
    @:tdfield
    static public function swap( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_>, _new_:go.GoInt64):go.GoInt64 {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L98"
        return go._internal.runtime.internal.atomic_.Atomic__xchgint64.xchgint64(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value), _new_);
    }
    @:keep
    @:tdfield
    static public function compareAndSwap( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_>, _old:go.GoInt64, _new_:go.GoInt64):Bool {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L90"
        return go._internal.runtime.internal.atomic_.Atomic__casint64.casint64(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value), _old, _new_);
    }
    @:keep
    @:tdfield
    static public function store( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_>, _value:go.GoInt64):Void {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L81"
        go._internal.runtime.internal.atomic_.Atomic__storeint64.storeint64(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function load( _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_>):go.GoInt64 {
        @:recv var _i:go.Ref<go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L74"
        return go._internal.runtime.internal.atomic_.Atomic__loadint64.loadint64(go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._value));
    }
}
