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
function _parseBase128Int(_bytes:go.Slice<go.GoUInt8>, _initOffset:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        var _ret = (0 : go.GoInt), _offset = (0 : go.GoInt), _err = (null : go.Error);
        _offset = _initOffset;
        var _ret64:go.GoInt64 = (0 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L310"
        {
            var _shifted = (0 : go.GoInt);
            while ((_offset < (_bytes.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L313"
                if (_shifted == ((5 : go.GoInt))) {
                    _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("base 128 integer too large" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L315"
                    return { _0 : _ret, _1 : _offset, _2 : _err };
                };
_ret64 = (_ret64 << ((7i64 : go.GoUInt64)) : go.GoInt64);
var _b = (_bytes[(_offset : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L321"
                if (((_shifted == (0 : go.GoInt)) && (_b == (128 : go.GoUInt8)) : Bool)) {
                    _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("integer is not minimally encoded" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L323"
                    return { _0 : _ret, _1 : _offset, _2 : _err };
                };
_ret64 = (_ret64 | (((_b & (127 : go.GoUInt8) : go.GoUInt8) : go.GoInt64)) : go.GoInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L326"
                _offset++;
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L327"
                if ((_b & (128 : go.GoUInt8) : go.GoUInt8) == ((0 : go.GoUInt8))) {
                    _ret = (_ret64 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L330"
                    if ((_ret64 > (2147483647i64 : go.GoInt64) : Bool)) {
                        _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("base 128 integer too large" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L333"
                    return { _0 : _ret, _1 : _offset, _2 : _err };
                };
                _shifted++;
            };
        };
        _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("truncated base 128 integer" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L337"
        return { _0 : _ret, _1 : _offset, _2 : _err };
    }
