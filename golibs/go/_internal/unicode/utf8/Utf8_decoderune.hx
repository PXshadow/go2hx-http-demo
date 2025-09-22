package go._internal.unicode.utf8;
function decodeRune(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt32; var _1 : go.GoInt; } {
        var _r = (0 : go.GoInt32), _size = (0 : go.GoInt);
        var _n = (_p.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L153"
        if ((_n < (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L154"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (0 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _p0 = (_p[(0 : go.GoInt)] : go.GoUInt8);
        var _x = (go._internal.unicode.utf8.Utf8__first._first[(_p0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L158"
        if ((_x >= (240 : go.GoUInt8) : Bool)) {
            var _mask = (((_x : go.GoInt32) << (31i64 : go.GoUInt64) : go.GoInt32) >> (31i64 : go.GoUInt64) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L163"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (((_p[(0 : go.GoInt)] : go.GoInt32) & ((_mask ^ (-1i64 : go.GoInt32) : go.GoInt32)) : go.GoInt32) | ((65533 : go.GoInt32) & _mask : go.GoInt32) : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _sz = ((_x & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
        var _accept = (go._internal.unicode.utf8.Utf8__acceptranges._acceptRanges[((_x >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)] : go._internal.unicode.utf8.Utf8_t_acceptrange.T_acceptRange);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L167"
        if ((_n < _sz : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L168"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _b1 = (_p[(1 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L171"
        if (((_b1 < _accept._lo : Bool) || (_accept._hi < _b1 : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L172"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L174"
        if ((_sz <= (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L175"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : ((((_p0 & (31 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (6i64 : go.GoUInt64) : go.GoInt32) | ((_b1 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) : go.GoInt32), _1 : (2 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _b2 = (_p[(2 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L178"
        if (((_b2 < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _b2 : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L179"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L181"
        if ((_sz <= (3 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L182"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (((((_p0 & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (12i64 : go.GoUInt64) : go.GoInt32) | (((_b1 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (6i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32) | ((_b2 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) : go.GoInt32), _1 : (3 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _b3 = (_p[(3 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L185"
        if (((_b3 < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _b3 : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L186"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L188"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : ((((((_p0 & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (18i64 : go.GoUInt64) : go.GoInt32) | (((_b1 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (12i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32) | (((_b2 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) << (6i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32) | ((_b3 & (63 : go.GoUInt8) : go.GoUInt8) : go.GoInt32) : go.GoInt32), _1 : (4 : go.GoInt) };
            _r = __tmp__._0;
            _size = __tmp__._1;
            __tmp__;
        };
    }
