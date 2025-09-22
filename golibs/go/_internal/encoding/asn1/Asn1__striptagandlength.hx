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
function _stripTagAndLength(_in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var __tmp__ = go._internal.encoding.asn1.Asn1__parsetagandlength._parseTagAndLength(_in, (0 : go.GoInt)), __0:go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength = __tmp__._0, _offset:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L455"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L456"
            return _in;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L458"
        return (_in.__slice__(_offset) : go.Slice<go.GoUInt8>);
    }
