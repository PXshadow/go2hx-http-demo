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
function _appendLength(_dst:go.Slice<go.GoUInt8>, _i:go.GoInt):go.Slice<go.GoUInt8> {
        var _n = (go._internal.encoding.asn1.Asn1__lengthlength._lengthLength(_i) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L234"
        while ((_n > (0 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__(((_i >> ((((_n - (1 : go.GoInt) : go.GoInt)) * (8 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoInt) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _n--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L238"
        return _dst;
    }
