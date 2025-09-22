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
function _makeUTF8String(_s:go.GoString):go._internal.encoding.asn1.Asn1_t_encoder.T_encoder {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L350"
        return go.Go.asInterface((_s : go._internal.encoding.asn1.Asn1_t_stringencoder.T_stringEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_stringencoderdott_stringencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_stringencoderdotT_stringEncoder);
    }
