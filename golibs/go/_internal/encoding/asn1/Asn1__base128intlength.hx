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
function _base128IntLength(_n:go.GoInt64):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L169"
        if (_n == ((0i64 : go.GoInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L170"
            return (1 : go.GoInt);
        };
        var _l = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L174"
        {
            var _i = (_n : go.GoInt64);
            while ((_i > (0i64 : go.GoInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L175"
                _l++;
                _i = (_i >> ((7i64 : go.GoUInt64)) : go.GoInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L178"
        return _l;
    }
