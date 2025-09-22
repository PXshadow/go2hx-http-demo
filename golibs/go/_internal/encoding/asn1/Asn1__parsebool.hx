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
function _parseBool(_bytes:go.Slice<go.GoUInt8>):{ var _0 : Bool; var _1 : go.Error; } {
        var _ret = false, _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L55"
        if ((_bytes.length) != ((1 : go.GoInt))) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("invalid boolean" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L57"
            return { _0 : _ret, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L63"
        {
            final __value__ = _bytes[(0 : go.GoInt)];
            if (__value__ == ((0 : go.GoUInt8))) {
                _ret = false;
            } else if (__value__ == ((255 : go.GoUInt8))) {
                _ret = true;
            } else {
                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("invalid boolean" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L72"
        return { _0 : _ret, _1 : _err };
    }
