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
function _parsePrintableString(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _ret = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L409"
        if (_bytes != null) for (__0 => _b in _bytes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L410"
            if (!go._internal.encoding.asn1.Asn1__isprintable._isPrintable(_b, true, true)) {
                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("PrintableString contains invalid character" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L412"
                return { _0 : _ret, _1 : _err };
            };
        };
        _ret = (_bytes : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L416"
        return { _0 : _ret, _1 : _err };
    }
