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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_byteEncoder_asInterface) class T_byteEncoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _c:go._internal.encoding.asn1.Asn1_t_byteencoder.T_byteEncoder, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go._internal.encoding.asn1.Asn1_t_byteencoder.T_byteEncoder = _c;
        _dst[(0 : go.GoInt)] = (_c : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function len( _c:go._internal.encoding.asn1.Asn1_t_byteencoder.T_byteEncoder):go.GoInt {
        @:recv var _c:go._internal.encoding.asn1.Asn1_t_byteencoder.T_byteEncoder = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L34"
        return (1 : go.GoInt);
    }
}
