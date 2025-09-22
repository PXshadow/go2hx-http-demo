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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_stringEncoder_asInterface) class T_stringEncoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _s:go._internal.encoding.asn1.Asn1_t_stringencoder.T_stringEncoder, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _s:go._internal.encoding.asn1.Asn1_t_stringencoder.T_stringEncoder = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L60"
        if (_dst.__copyTo__(_s) != ((_s.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L61"
            throw new go.AnyInterface(("internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
    }
    @:keep
    @:tdfield
    static public function len( _s:go._internal.encoding.asn1.Asn1_t_stringencoder.T_stringEncoder):go.GoInt {
        @:recv var _s:go._internal.encoding.asn1.Asn1_t_stringencoder.T_stringEncoder = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L56"
        return (_s.length);
    }
}
