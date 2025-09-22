package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.Kind_asInterface) class Kind_static_extension {
    @:keep
    @:tdfield
    static public function string( _k:go._internal.internal.abi.Abi_kind.Kind):go.GoString {
        @:recv var _k:go._internal.internal.abi.Abi_kind.Kind = _k;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L127"
        if (((_k : go.GoInt) < (go._internal.internal.abi.Abi__kindnames._kindNames.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L128"
            return go._internal.internal.abi.Abi__kindnames._kindNames[(_k : go.GoInt)]?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L130"
        return go._internal.internal.abi.Abi__kindnames._kindNames[(0 : go.GoInt)]?.__copy__();
    }
}
