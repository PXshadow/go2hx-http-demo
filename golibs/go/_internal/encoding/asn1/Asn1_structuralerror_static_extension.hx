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
@:keep @:allow(go._internal.encoding.asn1.Asn1.StructuralError_asInterface) class StructuralError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.encoding.asn1.Asn1_structuralerror.StructuralError):go.GoString {
        @:recv var _e:go._internal.encoding.asn1.Asn1_structuralerror.StructuralError = _e?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L41"
        return (("asn1: structure error: " : go.GoString) + _e.msg?.__copy__() : go.GoString)?.__copy__();
    }
}
