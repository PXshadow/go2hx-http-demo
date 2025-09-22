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
function _parseObjectIdentifier(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier; var _1 : go.Error; } {
        var _s = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L258"
        if ((_bytes.length) == ((0 : go.GoInt))) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("zero length OBJECT IDENTIFIER" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L260"
            return { _0 : _s, _1 : _err };
        };
        _s = (new go.Slice<go.GoInt>(((_bytes.length) + (1 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>);
        var __tmp__ = go._internal.encoding.asn1.Asn1__parsebase128int._parseBase128Int(_bytes, (0 : go.GoInt)), _v:go.GoInt = __tmp__._0, _offset:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L272"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L273"
            return { _0 : _s, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L275"
        if ((_v < (80 : go.GoInt) : Bool)) {
            _s[(0 : go.GoInt)] = (_v / (40 : go.GoInt) : go.GoInt);
            _s[(1 : go.GoInt)] = (_v % (40 : go.GoInt) : go.GoInt);
        } else {
            _s[(0 : go.GoInt)] = (2 : go.GoInt);
            _s[(1 : go.GoInt)] = (_v - (80 : go.GoInt) : go.GoInt);
        };
        var _i = (2 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L284"
        while ((_offset < (_bytes.length) : Bool)) {
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1__parsebase128int._parseBase128Int(_bytes, _offset);
                _v = @:tmpset0 __tmp__._0;
                _offset = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L286"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L287"
                return { _0 : _s, _1 : _err };
            };
_s[(_i : go.GoInt)] = _v;
            _i++;
        };
        _s = (_s.__slice__((0 : go.GoInt), _i) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L292"
        return { _0 : _s, _1 : _err };
    }
