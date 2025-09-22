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
function _appendTimeCommon(_dst:go.Slice<go.GoUInt8>, _t:go._internal.time.Time_time.Time):go.Slice<go.GoUInt8> {
        var __tmp__ = _t.date(), __0:go.GoInt = __tmp__._0, _month:go._internal.time.Time_month.Month = __tmp__._1, _day:go.GoInt = __tmp__._2;
        _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, (_month : go.GoInt));
        _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, _day);
        var __tmp__ = _t.clock(), _hour:go.GoInt = __tmp__._0, _min:go.GoInt = __tmp__._1, _sec:go.GoInt = __tmp__._2;
        _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, _hour);
        _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, _min);
        _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, _sec);
        var __tmp__ = _t.zone(), __1:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L433"
        if ((_offset / (60 : go.GoInt) : go.GoInt) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L435"
            return (_dst.__append__((90 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        } else if ((_offset > (0 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        } else if ((_offset < (0 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _offsetMinutes = (_offset / (60 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L443"
        if ((_offsetMinutes < (0 : go.GoInt) : Bool)) {
            _offsetMinutes = -_offsetMinutes;
        };
        _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, (_offsetMinutes / (60 : go.GoInt) : go.GoInt));
        _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, (_offsetMinutes % (60 : go.GoInt) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L450"
        return _dst;
    }
