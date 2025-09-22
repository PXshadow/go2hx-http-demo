package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.encoding.hex.Hex.InvalidByteError_asInterface) class InvalidByteError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.encoding.hex.Hex_invalidbyteerror.InvalidByteError):go.GoString {
        @:recv var _e:go._internal.encoding.hex.Hex_invalidbyteerror.InvalidByteError = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L63"
        return go._internal.fmt.Fmt_sprintf.sprintf(("encoding/hex: invalid byte: %#U" : go.GoString), new go.AnyInterface((_e : go.GoInt32), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int32_kind))))?.__copy__();
    }
}
