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
function _appendTwoDigits(_dst:go.Slice<go.GoUInt8>, _v:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L354"
        return (_dst.__append__((((48 : go.GoInt) + (((_v / (10 : go.GoInt) : go.GoInt)) % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8), (((48 : go.GoInt) + (_v % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
