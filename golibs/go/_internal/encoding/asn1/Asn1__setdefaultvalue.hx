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
function _setDefaultValue(_v:go._internal.reflect.Reflect_value.Value, _params:go._internal.encoding.asn1.Asn1_t_fieldparameters.T_fieldParameters):Bool {
        var _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1009"
        if (!_params._optional) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1010"
            return _ok;
        };
        _ok = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1013"
        if (_params._defaultValue == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1014"
            return _ok;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1016"
        if (go._internal.encoding.asn1.Asn1__canhavedefaultvalue._canHaveDefaultValue(_v.kind())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1017"
            _v.setInt(_params._defaultValue.value);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1019"
        return _ok;
    }
