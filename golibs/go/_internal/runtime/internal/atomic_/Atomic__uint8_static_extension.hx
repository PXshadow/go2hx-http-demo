package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Uint8_asInterface) class Uint8_static_extension {
    @:keep
    @:tdfield
    static public function or( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8>, _value:go.GoUInt8):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L153"
        go._internal.runtime.internal.atomic_.Atomic__or8.or8(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function and( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8>, _value:go.GoUInt8):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L142"
        go._internal.runtime.internal.atomic_.Atomic__and8.and8(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function store( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8>, _value:go.GoUInt8):Void {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L131"
        go._internal.runtime.internal.atomic_.Atomic__store8.store8(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value), _value);
    }
    @:keep
    @:tdfield
    static public function load( _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8>):go.GoUInt8 {
        @:recv var _u:go.Ref<go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L124"
        return go._internal.runtime.internal.atomic_.Atomic__load8.load8(go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._value));
    }
}
