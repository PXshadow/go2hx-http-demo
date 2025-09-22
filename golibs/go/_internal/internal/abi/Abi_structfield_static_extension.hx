package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.StructField_asInterface) class StructField_static_extension {
    @:keep
    @:tdfield
    static public function embedded( _f:go.Ref<go._internal.internal.abi.Abi_structfield.StructField>):Bool {
        @:recv var _f:go.Ref<go._internal.internal.abi.Abi_structfield.StructField> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L554"
        return (@:checkr _f ?? throw "null pointer dereference").name.isEmbedded();
    }
}
