package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.UnsafePointer_asInterface) class UnsafePointer_static_extension {
    @:keep
    @:tdfield
    static public function compareAndSwap( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer>, _old:go._internal.unsafe.Unsafe.UnsafePointer, _new_:go._internal.unsafe.Unsafe.UnsafePointer):Bool {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L512"
        return go._internal.runtime.internal.atomic_.Atomic___caspointer._casPointer(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _old, _new_);
    }
    @:keep
    @:tdfield
    static public function compareAndSwapNoWB( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer>, _old:go._internal.unsafe.Unsafe.UnsafePointer, _new_:go._internal.unsafe.Unsafe.UnsafePointer):Bool {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L505"
        return go._internal.runtime.internal.atomic_.Atomic__casp1.casp1(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _old, _new_);
    }
    @:keep
    @:tdfield
    static public function store( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer>, _value:go._internal.unsafe.Unsafe.UnsafePointer):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L484"
        go._internal.runtime.internal.atomic_.Atomic___storepointer._storePointer(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function storeNoWB( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer>, _value:go._internal.unsafe.Unsafe.UnsafePointer):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L479"
        go._internal.runtime.internal.atomic_.Atomic__storepnowb.storepNoWB((new go.AnyInterface(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), _value);
    }
    @:keep
    @:tdfield
    static public function load( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer>):go._internal.unsafe.Unsafe.UnsafePointer {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L466"
        return go._internal.runtime.internal.atomic_.Atomic__loadp.loadp((new go.AnyInterface(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer));
    }
}
