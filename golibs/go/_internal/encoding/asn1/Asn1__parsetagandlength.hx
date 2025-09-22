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
function _parseTagAndLength(_bytes:go.Slice<go.GoUInt8>, _initOffset:go.GoInt):{ var _0 : go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength; var _1 : go.GoInt; var _2 : go.Error; } {
        var _ret = ({} : go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength), _offset = (0 : go.GoInt), _err = (null : go.Error);
        _offset = _initOffset;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L534"
        if ((_offset >= (_bytes.length) : Bool)) {
            _err = go._internal.errors.Errors_new_.new_(("asn1: internal error in parseTagAndLength" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L536"
            return { _0 : _ret, _1 : _offset, _2 : _err };
        };
        var _b = (_bytes[(_offset : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L539"
        _offset++;
        _ret._class = ((_b >> (6i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt);
        _ret._isCompound = (_b & (32 : go.GoUInt8) : go.GoUInt8) == ((32 : go.GoUInt8));
        _ret._tag = ((_b & (31 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L546"
        if (_ret._tag == ((31 : go.GoInt))) {
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1__parsebase128int._parseBase128Int(_bytes, _offset);
                _ret._tag = @:tmpset0 __tmp__._0;
                _offset = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L548"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L549"
                return { _0 : _ret, _1 : _offset, _2 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L552"
            if ((_ret._tag < (31 : go.GoInt) : Bool)) {
                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("non-minimal tag" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L554"
                return { _0 : _ret, _1 : _offset, _2 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L557"
        if ((_offset >= (_bytes.length) : Bool)) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("truncated tag or length" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L559"
            return { _0 : _ret, _1 : _offset, _2 : _err };
        };
        _b = _bytes[(_offset : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L562"
        _offset++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L563"
        if ((_b & (128 : go.GoUInt8) : go.GoUInt8) == ((0 : go.GoUInt8))) {
            _ret._length = ((_b & (127 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
        } else {
            var _numBytes = ((_b & (127 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L569"
            if (_numBytes == ((0 : go.GoInt))) {
                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("indefinite length found (not DER)" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L571"
                return { _0 : _ret, _1 : _offset, _2 : _err };
            };
            _ret._length = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L574"
            {
                var _i = (0 : go.GoInt);
                while ((_i < _numBytes : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L575"
                    if ((_offset >= (_bytes.length) : Bool)) {
                        _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("truncated tag or length" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L577"
                        return { _0 : _ret, _1 : _offset, _2 : _err };
                    };
_b = _bytes[(_offset : go.GoInt)];
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L580"
                    _offset++;
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L581"
                    if ((_ret._length >= (8388608 : go.GoInt) : Bool)) {
                        _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("length too large" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L585"
                        return { _0 : _ret, _1 : _offset, _2 : _err };
                    };
_ret._length = (_ret._length << ((8i64 : go.GoUInt64)) : go.GoInt);
_ret._length = (_ret._length | ((_b : go.GoInt)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L589"
                    if (_ret._length == ((0 : go.GoInt))) {
                        _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("superfluous leading zeros in length" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L592"
                        return { _0 : _ret, _1 : _offset, _2 : _err };
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L596"
            if ((_ret._length < (128 : go.GoInt) : Bool)) {
                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("non-minimal length" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L598"
                return { _0 : _ret, _1 : _offset, _2 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L602"
        return { _0 : _ret, _1 : _offset, _2 : _err };
    }
