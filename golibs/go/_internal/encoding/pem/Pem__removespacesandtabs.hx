package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
function _removeSpacesAndTabs(_data:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L61"
        if (!go._internal.bytes.Bytes_containsany.containsAny(_data, (" \t" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L64"
            return _data;
        };
        var _result = (new go.Slice<go.GoUInt8>((_data.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L69"
        if (_data != null) for (__0 => _b in _data) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L70"
            if (((_b == (32 : go.GoUInt8)) || (_b == (9 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L71"
                continue;
            };
            _result[(_n : go.GoInt)] = _b;
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L74"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L77"
        return (_result.__slice__((0 : go.GoInt), _n) : go.Slice<go.GoUInt8>);
    }
