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
function _appendBase128Int(_dst:go.Slice<go.GoUInt8>, _n:go.GoInt64):go.Slice<go.GoUInt8> {
        var _l = (go._internal.encoding.asn1.Asn1__base128intlength._base128IntLength(_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L184"
        {
            var _i = (_l - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                var _o = ((_n >> ((_i * (7 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoInt64) : go.GoUInt8);
_o = (_o & ((127 : go.GoUInt8)) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L187"
                if (_i != ((0 : go.GoInt))) {
                    _o = (_o | ((128 : go.GoUInt8)) : go.GoUInt8);
                };
_dst = (_dst.__append__(_o) : go.Slice<go.GoUInt8>);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L194"
        return _dst;
    }
