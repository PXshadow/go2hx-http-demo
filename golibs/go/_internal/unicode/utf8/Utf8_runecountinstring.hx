package go._internal.unicode.utf8;
function runeCountInString(_s:go.GoString):go.GoInt {
        var _n = (0 : go.GoInt);
        var _ns = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L439"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _ns : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L441"
                if ((_c < (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L443"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L444"
                    {
                        _n++;
                        continue;
                    };
                };
var _x = (go._internal.unicode.utf8.Utf8__first._first[(_c : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L447"
                if (_x == ((241 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L448"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L449"
                    {
                        _n++;
                        continue;
                    };
                };
var _size = ((_x & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L452"
                if (((_i + _size : go.GoInt) > _ns : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L453"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L454"
                    {
                        _n++;
                        continue;
                    };
                };
var _accept = (go._internal.unicode.utf8.Utf8__acceptranges._acceptRanges[((_x >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)] : go._internal.unicode.utf8.Utf8_t_acceptrange.T_acceptRange);
//"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L457"
                {
                    var _c = (_s[(_i + (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                    if (((_c < _accept._lo : Bool) || (_accept._hi < _c : Bool) : Bool)) {
                        _size = (1 : go.GoInt);
                    } else if (_size == ((2 : go.GoInt))) {} else {
                        var _c = (_s[(_i + (2 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                        if (((_c < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _c : Bool) : Bool)) {
                            _size = (1 : go.GoInt);
                        } else if (_size == ((3 : go.GoInt))) {} else {
                            var _c = (_s[(_i + (3 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                            if (((_c < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _c : Bool) : Bool)) {
                                _size = (1 : go.GoInt);
                            };
                        };
                    };
                };
_i = (_i + (_size) : go.GoInt);
                _n++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L468"
        return _n;
    }
