package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Float64_asInterface) class Float64_static_extension {
    @:keep
    @:tdfield
    static public function store( _f:go.Ref<go._internal.runtime.internal.atomic_.Atomic__float64.Float64>, _value:go.GoFloat64):Void {
        @:recv var _f:go.Ref<go._internal.runtime.internal.atomic_.Atomic__float64.Float64> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L445"
        (@:checkr _f ?? throw "null pointer dereference")._u.store(((new go.AnyInterface(go.Go.pointer(_value), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Pointer<go.GoUInt64>).value);
    }
    @:keep
    @:tdfield
    static public function load( _f:go.Ref<go._internal.runtime.internal.atomic_.Atomic__float64.Float64>):go.GoFloat64 {
        @:recv var _f:go.Ref<go._internal.runtime.internal.atomic_.Atomic__float64.Float64> = _f;
        var _r = ((@:checkr _f ?? throw "null pointer dereference")._u.load() : go.GoUInt64);
        var _r__pointer__ = go.Go.pointer(_r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L438"
        return ((new go.AnyInterface(_r__pointer__, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Pointer<go.GoFloat64>).value;
    }
}
