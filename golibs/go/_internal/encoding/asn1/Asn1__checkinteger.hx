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
function _checkInteger(_bytes:go.Slice<go.GoUInt8>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L80"
        if ((_bytes.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L81"
            return go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("empty integer" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L83"
        if ((_bytes.length) == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L84"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L86"
        if (((((_bytes[(0 : go.GoInt)] == (0 : go.GoUInt8)) && ((_bytes[(1 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) == (0 : go.GoUInt8)) : Bool)) || (((_bytes[(0 : go.GoInt)] == (255 : go.GoUInt8)) && ((_bytes[(1 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) == (128 : go.GoUInt8)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L87"
            return go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("integer not minimally-encoded" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L89"
        return (null : go.Error);
    }
