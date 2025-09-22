package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Pointer__asInterface) class Pointer__static_extension {
    @:keep
    @:tdfield
    overload inline extern static public function compareAndSwap<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>, _old:go.Pointer<T_>, _new_:go.Pointer<T_>):Bool return compareAndSwap__tp__0(_p, _old, _new_);
    @:tdfield
    static public function compareAndSwap__tp__0<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>, _old:go.Pointer<T_>, _new_:go.Pointer<T_>):Bool {
        @:recv var _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L570"
        return (@:checkr _p ?? throw "null pointer dereference")._u.compareAndSwap((new go.AnyInterface(_old, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), (new go.AnyInterface(_new_, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer));
    }
    @:keep
    @:tdfield
    overload inline extern static public function compareAndSwapNoWB<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>, _old:go.Pointer<T_>, _new_:go.Pointer<T_>):Bool return compareAndSwapNoWB__tp__0(_p, _old, _new_);
    @:tdfield
    static public function compareAndSwapNoWB__tp__0<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>, _old:go.Pointer<T_>, _new_:go.Pointer<T_>):Bool {
        @:recv var _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L562"
        return (@:checkr _p ?? throw "null pointer dereference")._u.compareAndSwapNoWB((new go.AnyInterface(_old, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), (new go.AnyInterface(_new_, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer));
    }
    @:keep
    @:tdfield
    overload inline extern static public function store<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>, _value:go.Pointer<T_>):Void store__tp__0(_p, _value);
    @:tdfield
    static public function store__tp__0<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>, _value:go.Pointer<T_>):Void {
        @:recv var _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L546"
        (@:checkr _p ?? throw "null pointer dereference")._u.store((new go.AnyInterface(_value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer));
    }
    @:keep
    @:tdfield
    overload inline extern static public function storeNoWB<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>, _value:go.Pointer<T_>):Void storeNoWB__tp__0(_p, _value);
    @:tdfield
    static public function storeNoWB__tp__0<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>, _value:go.Pointer<T_>):Void {
        @:recv var _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L539"
        (@:checkr _p ?? throw "null pointer dereference")._u.storeNoWB((new go.AnyInterface(_value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer));
    }
    @:keep
    @:tdfield
    overload inline extern static public function load<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>):go.Pointer<T_> return load__tp__0(_p);
    @:tdfield
    static public function load__tp__0<T_>( _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>>):go.Pointer<T_> {
        @:recv var _p:go.Ref<go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L526"
        return ((@:checkr _p ?? throw "null pointer dereference")._u.load().__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Pointer<T_>);
    }
}
