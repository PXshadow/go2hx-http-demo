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
function _parseBitString(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go._internal.encoding.asn1.Asn1_bitstring.BitString; var _1 : go.Error; } {
        var _ret = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L196"
        if ((_bytes.length) == ((0 : go.GoInt))) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("zero length BIT STRING" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L198"
            return { _0 : _ret, _1 : _err };
        };
        var _paddingBits = (_bytes[(0 : go.GoInt)] : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L201"
        if ((((_paddingBits > (7 : go.GoInt) : Bool) || ((_bytes.length) == ((1 : go.GoInt)) && (_paddingBits > (0 : go.GoInt) : Bool) : Bool) : Bool) || ((_bytes[((_bytes.length) - (1 : go.GoInt) : go.GoInt)] & (((((1 : go.GoUInt8) << _bytes[(0 : go.GoInt)] : go.GoUInt8)) - (1 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8) != (0 : go.GoUInt8)) : Bool)) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("invalid padding bits in BIT STRING" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L205"
            return { _0 : _ret, _1 : _err };
        };
        _ret.bitLength = (((((_bytes.length) - (1 : go.GoInt) : go.GoInt)) * (8 : go.GoInt) : go.GoInt) - _paddingBits : go.GoInt);
        _ret.bytes = (_bytes.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L209"
        return { _0 : _ret, _1 : _err };
    }
