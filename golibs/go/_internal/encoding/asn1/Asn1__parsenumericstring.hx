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
function _parseNumericString(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _ret = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L390"
        if (_bytes != null) for (__0 => _b in _bytes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L391"
            if (!go._internal.encoding.asn1.Asn1__isnumeric._isNumeric(_b)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L392"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("NumericString contains invalid character" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError) };
                    _ret = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L395"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (_bytes : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            _ret = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
