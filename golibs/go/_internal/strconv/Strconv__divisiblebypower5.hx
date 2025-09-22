package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _divisibleByPower5(_m:go.GoUInt64, _k:go.GoInt):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L547"
        if (_m == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L548"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L550"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _k : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L551"
                if ((_m % (5i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L552"
                    return false;
                };
_m = (_m / ((5i64 : go.GoUInt64)) : go.GoUInt64);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L556"
        return true;
    }
