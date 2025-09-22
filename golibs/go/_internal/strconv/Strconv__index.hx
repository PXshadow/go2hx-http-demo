package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _index(_s:go.GoString, _c:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/bytealg_bootstrap.go#L12"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/bytealg_bootstrap.go#L13"
                if (_s[(_i : go.GoInt)] == (_c)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/bytealg_bootstrap.go#L14"
                    return _i;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/bytealg_bootstrap.go#L17"
        return (-1 : go.GoInt);
    }
