package go._internal.unicode.utf8;
function runeCount(_p:go.Slice<go.GoUInt8>):go.GoInt {
        var _np = (_p.length : go.GoInt);
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L403"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _np : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L404"
                _n++;
                var _c = (_p[(_i : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L406"
                if ((_c < (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L408"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L409"
                    continue;
                };
                var _x = (go._internal.unicode.utf8.Utf8__first._first[(_c : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L412"
                if (_x == ((241 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L413"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L414"
                    continue;
                };
                var _size = ((_x & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L417"
                if (((_i + _size : go.GoInt) > _np : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L418"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L419"
                    continue;
                };
                var _accept = (go._internal.unicode.utf8.Utf8__acceptranges._acceptRanges[((_x >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)] : go._internal.unicode.utf8.Utf8_t_acceptrange.T_acceptRange);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L422"
                {
                    var _c = (_p[(_i + (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                    if (((_c < _accept._lo : Bool) || (_accept._hi < _c : Bool) : Bool)) {
                        _size = (1 : go.GoInt);
                    } else if (_size == ((2 : go.GoInt))) {} else {
                        var _c = (_p[(_i + (2 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                        if (((_c < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _c : Bool) : Bool)) {
                            _size = (1 : go.GoInt);
                        } else if (_size == ((3 : go.GoInt))) {} else {
                            var _c = (_p[(_i + (3 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                            if (((_c < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _c : Bool) : Bool)) {
                                _size = (1 : go.GoInt);
                            };
                        };
                    };
                };
                _i = (_i + (_size) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L433"
        return _n;
    }
