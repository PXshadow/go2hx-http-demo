package go._internal.encoding.asn1;
import go._internal.math.big.Big;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.errors.Errors;
import go._internal.unicode.utf16.Utf16;
import go._internal.strings.Strings;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
import go._internal.bytes.Bytes;
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_bytesEncoder_asInterface) class T_bytesEncoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _b:go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _b:go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L48"
        if (_dst.__copyTo__(_b) != ((_b.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L49"
            throw new go.AnyInterface(("internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
    }
    @:keep
    @:tdfield
    static public function len( _b:go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder):go.GoInt {
        @:recv var _b:go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L44"
        return (_b.length);
    }
}
