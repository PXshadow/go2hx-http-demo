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
function _parseUTCTime(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } {
        var _ret = ({} : go._internal.time.Time_time.Time), _err = (null : go.Error);
        var _s = ((_bytes : go.GoString)?.__copy__() : go.GoString);
        var _formatStr = (("0601021504Z0700" : go.GoString) : go.GoString);
        {
            var __tmp__ = go._internal.time.Time_parse.parse(_formatStr?.__copy__(), _s?.__copy__());
            _ret = @:tmpset0 __tmp__._0?.__copy__();
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L347"
        if (_err != null) {
            _formatStr = ("060102150405Z0700" : go.GoString);
            {
                var __tmp__ = go._internal.time.Time_parse.parse(_formatStr?.__copy__(), _s?.__copy__());
                _ret = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L351"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L352"
            return { _0 : _ret, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L355"
        {
            var _serialized = (_ret.format(_formatStr?.__copy__())?.__copy__() : go.GoString);
            if (_serialized != (_s)) {
                _err = go._internal.fmt.Fmt_errorf.errorf(("asn1: time did not serialize back to the original value and may be invalid: given %q, but serialized as %q" : go.GoString), new go.AnyInterface(_s, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_serialized, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L357"
                return { _0 : _ret, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L360"
        if ((_ret.year() >= (2050 : go.GoInt) : Bool)) {
            _ret = _ret.addDate((-100 : go.GoInt), (0 : go.GoInt), (0 : go.GoInt))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L365"
        return { _0 : _ret, _1 : _err };
    }
