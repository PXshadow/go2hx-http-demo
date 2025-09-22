package go._internal.unicode.utf8;
function validString(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L530"
        while (((_s.length) >= (8 : go.GoInt) : Bool)) {
            var _first32 = ((((_s[(0 : go.GoInt)] : go.GoUInt32) | ((_s[(1 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_s[(2 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_s[(3 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
            var _second32 = ((((_s[(4 : go.GoInt)] : go.GoUInt32) | ((_s[(5 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_s[(6 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_s[(7 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L537"
            if ((((_first32 | _second32 : go.GoUInt32)) & (-2139062144u32 : go.GoUInt32) : go.GoUInt32) != ((0u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L539"
                break;
            };
            _s = (_s.__slice__((8 : go.GoInt)) : go.GoString)?.__copy__();
        };
        var _n = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L544"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _si = (_s[(_i : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L546"
                if ((_si < (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L547"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L548"
                    continue;
                };
                var _x = (go._internal.unicode.utf8.Utf8__first._first[(_si : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L551"
                if (_x == ((241 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L552"
                    return false;
                };
                var _size = ((_x & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L555"
                if (((_i + _size : go.GoInt) > _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L556"
                    return false;
                };
                var _accept = (go._internal.unicode.utf8.Utf8__acceptranges._acceptRanges[((_x >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)] : go._internal.unicode.utf8.Utf8_t_acceptrange.T_acceptRange);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L559"
                {
                    var _c = (_s[(_i + (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                    if (((_c < _accept._lo : Bool) || (_accept._hi < _c : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L560"
                        return false;
                    } else if (_size == ((2 : go.GoInt))) {} else {
                        var _c = (_s[(_i + (2 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                        if (((_c < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _c : Bool) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L563"
                            return false;
                        } else if (_size == ((3 : go.GoInt))) {} else {
                            var _c = (_s[(_i + (3 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                            if (((_c < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _c : Bool) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L566"
                                return false;
                            };
                        };
                    };
                };
                _i = (_i + (_size) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L570"
        return true;
    }
