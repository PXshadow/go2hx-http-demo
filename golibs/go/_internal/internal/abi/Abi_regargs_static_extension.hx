package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.RegArgs_asInterface) class RegArgs_static_extension {
    @:keep
    @:tdfield
    static public function intRegArgAddr( _r:go.Ref<go._internal.internal.abi.Abi_regargs.RegArgs>, _reg:go.GoInt, _argSize:go.GoUIntptr):go._internal.unsafe.Unsafe.UnsafePointer {
        @:recv var _r:go.Ref<go._internal.internal.abi.Abi_regargs.RegArgs> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L75"
        if ((((_argSize > (new go.GoUIntptr(4) : go.GoUIntptr) : Bool) || _argSize == ((new go.GoUIntptr(0) : go.GoUIntptr)) : Bool) || ((_argSize & ((_argSize - (new go.GoUIntptr(1) : go.GoUIntptr) : go.GoUIntptr)) : go.GoUIntptr) != (new go.GoUIntptr(0) : go.GoUIntptr)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L76"
            throw new go.AnyInterface(("invalid argSize" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _offset = ((new go.GoUIntptr((new go.GoUIntptr(0) : go.GoUIntptr)) : go.GoUIntptr) : go.GoUIntptr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L79"
        if (false) {
            _offset = ((new go.GoUIntptr(4) : go.GoUIntptr) - _argSize : go.GoUIntptr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L82"
        return (new go.AnyInterface(((new go.GoUIntptr((new go.AnyInterface(go.Go.pointer((@:checkr _r ?? throw "null pointer dereference").ints[(_reg : go.GoInt)]), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer)) : go.GoUIntptr) + _offset : go.GoUIntptr), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer);
    }
    @:keep
    @:tdfield
    static public function dump( _r:go.Ref<go._internal.internal.abi.Abi_regargs.RegArgs>):Void {
        @:recv var _r:go.Ref<go._internal.internal.abi.Abi_regargs.RegArgs> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L48"
        go.Go.print(("Ints:" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L49"
        for (__0 => _x in (@:checkr _r ?? throw "null pointer dereference").ints.__copy__()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L50"
            go.Go.print((" " : go.GoString), _x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L52"
        go.Go.println("");
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L53"
        go.Go.print(("Floats:" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L54"
        for (__1 => _x in (@:checkr _r ?? throw "null pointer dereference").floats.__copy__()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L55"
            go.Go.print((" " : go.GoString), @:privateAccess ((_x).toBasic() : haxe.UInt64).toString());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L57"
        go.Go.println("");
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L58"
        go.Go.print(("Ptrs:" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L59"
        for (__2 => _x in (@:checkr _r ?? throw "null pointer dereference").ptrs.__copy__()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L60"
            go.Go.print((" " : go.GoString), _x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L62"
        go.Go.println("");
    }
}
