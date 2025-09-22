package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.UncommonType_asInterface) class UncommonType_static_extension {
    @:keep
    @:tdfield
    static public function exportedMethods( _t:go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>):go.Slice<go._internal.internal.abi.Abi_method.Method> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L213"
        if ((@:checkr _t ?? throw "null pointer dereference").xcount == ((0 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L214"
            return (null : go.Slice<go._internal.internal.abi.Abi_method.Method>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L216"
        return ((go._internal.internal.abi.Abi__addchecked._addChecked((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), (new go.GoUIntptr((@:checkr _t ?? throw "null pointer dereference").moff) : go.GoUIntptr), ("t.xcount > 0" : go.GoString)).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go.GoArray<go._internal.internal.abi.Abi_method.Method>>).__slice__(0, (@:checkr _t ?? throw "null pointer dereference").xcount, (@:checkr _t ?? throw "null pointer dereference").xcount) : go.Slice<go._internal.internal.abi.Abi_method.Method>);
    }
    @:keep
    @:tdfield
    static public function methods( _t:go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>):go.Slice<go._internal.internal.abi.Abi_method.Method> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L206"
        if ((@:checkr _t ?? throw "null pointer dereference").mcount == ((0 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L207"
            return (null : go.Slice<go._internal.internal.abi.Abi_method.Method>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L209"
        return ((go._internal.internal.abi.Abi__addchecked._addChecked((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), (new go.GoUIntptr((@:checkr _t ?? throw "null pointer dereference").moff) : go.GoUIntptr), ("t.mcount > 0" : go.GoString)).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go.GoArray<go._internal.internal.abi.Abi_method.Method>>).__slice__(0, (@:checkr _t ?? throw "null pointer dereference").mcount, (@:checkr _t ?? throw "null pointer dereference").mcount) : go.Slice<go._internal.internal.abi.Abi_method.Method>);
    }
}
