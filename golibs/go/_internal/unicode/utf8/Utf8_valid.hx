package go._internal.unicode.utf8;
function valid(_p:go.Slice<go.GoUInt8>):Bool {
        _p = (_p.__slice__(0, (_p.length), (_p.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L484"
        while (((_p.length) >= (8 : go.GoInt) : Bool)) {
            var _first32 = ((((_p[(0 : go.GoInt)] : go.GoUInt32) | ((_p[(1 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(2 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(3 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
            var _second32 = ((((_p[(4 : go.GoInt)] : go.GoUInt32) | ((_p[(5 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(6 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(7 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L491"
            if ((((_first32 | _second32 : go.GoUInt32)) & (-2139062144u32 : go.GoUInt32) : go.GoUInt32) != ((0u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L493"
                break;
            };
            _p = (_p.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        var _n = (_p.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L498"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _pi = (_p[(_i : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L500"
                if ((_pi < (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L501"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L502"
                    continue;
                };
                var _x = (go._internal.unicode.utf8.Utf8__first._first[(_pi : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L505"
                if (_x == ((241 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L506"
                    return false;
                };
                var _size = ((_x & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L509"
                if (((_i + _size : go.GoInt) > _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L510"
                    return false;
                };
                var _accept = (go._internal.unicode.utf8.Utf8__acceptranges._acceptRanges[((_x >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)] : go._internal.unicode.utf8.Utf8_t_acceptrange.T_acceptRange);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L513"
                {
                    var _c = (_p[(_i + (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                    if (((_c < _accept._lo : Bool) || (_accept._hi < _c : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L514"
                        return false;
                    } else if (_size == ((2 : go.GoInt))) {} else {
                        var _c = (_p[(_i + (2 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                        if (((_c < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _c : Bool) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L517"
                            return false;
                        } else if (_size == ((3 : go.GoInt))) {} else {
                            var _c = (_p[(_i + (3 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                            if (((_c < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _c : Bool) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L520"
                                return false;
                            };
                        };
                    };
                };
                _i = (_i + (_size) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L524"
        return true;
    }
