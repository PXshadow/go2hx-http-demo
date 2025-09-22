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
function _appendTagAndLength(_dst:go.Slice<go.GoUInt8>, _t:go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength):go.Slice<go.GoUInt8> {
        var _b = ((_t._class : go.GoUInt8) << (6i64 : go.GoUInt64) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L252"
        if (_t._isCompound) {
            _b = (_b | ((32 : go.GoUInt8)) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L255"
        if ((_t._tag >= (31 : go.GoInt) : Bool)) {
            _b = (_b | ((31 : go.GoUInt8)) : go.GoUInt8);
            _dst = (_dst.__append__(_b) : go.Slice<go.GoUInt8>);
            _dst = go._internal.encoding.asn1.Asn1__appendbase128int._appendBase128Int(_dst, (_t._tag : go.GoInt64));
        } else {
            _b = (_b | ((_t._tag : go.GoUInt8)) : go.GoUInt8);
            _dst = (_dst.__append__(_b) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L264"
        if ((_t._length >= (128 : go.GoInt) : Bool)) {
            var _l = (go._internal.encoding.asn1.Asn1__lengthlength._lengthLength(_t._length) : go.GoInt);
            _dst = (_dst.__append__(((128 : go.GoUInt8) | (_l : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _dst = go._internal.encoding.asn1.Asn1__appendlength._appendLength(_dst, _t._length);
        } else {
            _dst = (_dst.__append__((_t._length : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L272"
        return _dst;
    }
