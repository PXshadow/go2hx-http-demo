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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_invalidUnmarshalError_asInterface) class T_invalidUnmarshalError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.encoding.asn1.Asn1_t_invalidunmarshalerror.T_invalidUnmarshalError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.encoding.asn1.Asn1_t_invalidunmarshalerror.T_invalidUnmarshalError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1103"
        if ((@:checkr _e ?? throw "null pointer dereference").type == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1104"
            return ("asn1: Unmarshal recipient value is nil" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1107"
        if ((@:checkr _e ?? throw "null pointer dereference").type.kind() != ((22u32 : go._internal.reflect.Reflect_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1108"
            return (("asn1: Unmarshal recipient value is non-pointer " : go.GoString) + ((@:checkr _e ?? throw "null pointer dereference").type.string() : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1110"
        return (("asn1: Unmarshal recipient value is nil " : go.GoString) + ((@:checkr _e ?? throw "null pointer dereference").type.string() : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
}
