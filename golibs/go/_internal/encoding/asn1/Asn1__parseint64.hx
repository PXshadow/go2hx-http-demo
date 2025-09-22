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
function _parseInt64(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var _ret = (0 : go.GoInt64), _err = (null : go.Error);
        _err = go._internal.encoding.asn1.Asn1__checkinteger._checkInteger(_bytes);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L96"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L97"
            return { _0 : _ret, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L99"
        if (((_bytes.length) > (8 : go.GoInt) : Bool)) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("integer too large" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L102"
            return { _0 : _ret, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L104"
        {
            var _bytesRead = (0 : go.GoInt);
            while ((_bytesRead < (_bytes.length) : Bool)) {
                _ret = (_ret << ((8i64 : go.GoUInt64)) : go.GoInt64);
_ret = (_ret | ((_bytes[(_bytesRead : go.GoInt)] : go.GoInt64)) : go.GoInt64);
                _bytesRead++;
            };
        };
        _ret = (_ret << (((64 : go.GoUInt8) - ((_bytes.length : go.GoUInt8) * (8 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) : go.GoInt64);
        _ret = (_ret >> (((64 : go.GoUInt8) - ((_bytes.length : go.GoUInt8) * (8 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L112"
        return { _0 : _ret, _1 : _err };
    }
