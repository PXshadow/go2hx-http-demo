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
function _parseInt32(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt32; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L118"
        {
            var _err = (go._internal.encoding.asn1.Asn1__checkinteger._checkInteger(_bytes) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L119"
                return { _0 : (0 : go.GoInt32), _1 : _err };
            };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1__parseint64._parseInt64(_bytes), _ret64:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L122"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L123"
            return { _0 : (0 : go.GoInt32), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L125"
        if (_ret64 != (((_ret64 : go.GoInt32) : go.GoInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L126"
            return { _0 : (0 : go.GoInt32), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("integer too large" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L128"
        return { _0 : (_ret64 : go.GoInt32), _1 : (null : go.Error) };
    }
