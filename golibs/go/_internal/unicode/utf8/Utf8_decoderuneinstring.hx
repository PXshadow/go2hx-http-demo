package go._internal.unicode.utf8;
function decodeRuneInString(_s:go.GoString):{ var _0 : go.GoInt32; var _1 : go.GoInt; } {
        var _r = (0 : go.GoInt32), _size = (0 : go.GoInt);
        var _n = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L201"
        if ((_n < (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L202"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (0 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _s0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        var _x = (go._internal.unicode.utf8.Utf8__first._first[(_s0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L206"
        if ((_x >= (240 : go.GoUInt8) : Bool)) {
            var _mask = (((_x : go.GoInt32) << (31i64 : go.GoUInt64) : go.GoInt32) >> (31i64 : go.GoUInt64) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L211"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (((_s[(0 : go.GoInt)] : go.GoInt32) & ((_mask ^ (-1i64 : go.GoInt32) : go.GoInt32)) : go.GoInt32) | ((65533 : go.GoInt32) & _mask : go.GoInt32) : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _sz = ((_x & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
        var _accept = (go._internal.unicode.utf8.Utf8__acceptranges._acceptRanges[((_x >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)] : go._internal.unicode.utf8.Utf8_t_acceptrange.T_acceptRange);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L215"
        if ((_n < _sz : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L216"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _s1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L219"
        if (((_s1 < _accept._lo : Bool) || (_accept._hi < _s1 : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L220"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L222"
        if ((_sz <= (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L223"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : ((((_s0 & (31 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (6i64 : go.GoUInt64) : go.GoInt32) | ((_s1 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) : go.GoInt32), _1 : (2 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _s2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L226"
        if (((_s2 < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _s2 : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L227"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L229"
        if ((_sz <= (3 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L230"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (((((_s0 & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (12i64 : go.GoUInt64) : go.GoInt32) | (((_s1 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (6i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32) | ((_s2 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) : go.GoInt32), _1 : (3 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _s3 = (_s[(3 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L233"
        if (((_s3 < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _s3 : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L234"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L236"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : ((((((_s0 & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (18i64 : go.GoUInt64) : go.GoInt32) | (((_s1 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (12i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32) | (((_s2 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (6i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32) | ((_s3 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) : go.GoInt32), _1 : (4 : go.GoInt) };
            _r = __tmp__._0;
            _size = __tmp__._1;
            __tmp__;
        };
    }
