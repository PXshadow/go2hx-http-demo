package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _underscoreOK(_s:go.GoString):Bool {
        var _saw = (94 : go.GoInt32);
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L297"
        if ((((_s.length) >= (1 : go.GoInt) : Bool) && (((_s[(0 : go.GoInt)] == (45 : go.GoUInt8)) || (_s[(0 : go.GoInt)] == (43 : go.GoUInt8)) : Bool)) : Bool)) {
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        var _hex = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L303"
        if (((((_s.length) >= (2 : go.GoInt) : Bool) && _s[(0 : go.GoInt)] == ((48 : go.GoUInt8)) : Bool) && (((go._internal.strconv.Strconv__lower._lower(_s[(1 : go.GoInt)]) == ((98 : go.GoUInt8)) || go._internal.strconv.Strconv__lower._lower(_s[(1 : go.GoInt)]) == ((111 : go.GoUInt8)) : Bool) || (go._internal.strconv.Strconv__lower._lower(_s[(1 : go.GoInt)]) == (120 : go.GoUInt8)) : Bool)) : Bool)) {
            _i = (2 : go.GoInt);
            _saw = (48 : go.GoInt32);
            _hex = go._internal.strconv.Strconv__lower._lower(_s[(1 : go.GoInt)]) == ((120 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L310"
        while ((_i < (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L312"
            if (((((48 : go.GoUInt8) <= _s[(_i : go.GoInt)] : Bool) && (_s[(_i : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool) || ((_hex && ((97 : go.GoUInt8) <= go._internal.strconv.Strconv__lower._lower(_s[(_i : go.GoInt)]) : Bool) : Bool) && (go._internal.strconv.Strconv__lower._lower(_s[(_i : go.GoInt)]) <= (102 : go.GoUInt8) : Bool) : Bool) : Bool)) {
                _saw = (48 : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L314"
                {
                    _i++;
                    continue;
                };
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L317"
            if (_s[(_i : go.GoInt)] == ((95 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L318"
                if (_saw != ((48 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L319"
                    return false;
                };
                _saw = (95 : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L322"
                {
                    _i++;
                    continue;
                };
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L325"
            if (_saw == ((95 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L326"
                return false;
            };
_saw = (33 : go.GoInt32);
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L331"
        return _saw != ((95 : go.GoInt32));
    }
