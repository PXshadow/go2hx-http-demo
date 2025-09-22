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
function _invalidLength(_offset:go.GoInt, _length:go.GoInt, _sliceLength:go.GoInt):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L672"
        return (((_offset + _length : go.GoInt) < _offset : Bool) || ((_offset + _length : go.GoInt) > _sliceLength : Bool) : Bool);
    }
