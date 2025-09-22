package go._internal.unicode.utf16;
function encodeRune(_r:go.GoInt32):{ var _0 : go.GoInt32; var _1 : go.GoInt32; } {
        var _r1 = (0 : go.GoInt32), _r2 = (0 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L48"
        if (((_r < (65536 : go.GoInt32) : Bool) || (_r > (1114111 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L49"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt32; } = { _0 : (65533 : go.GoInt32), _1 : (65533 : go.GoInt32) };
                _r1 = __tmp__._0;
                _r2 = __tmp__._1;
                __tmp__;
            };
        };
        _r = (_r - ((65536 : go.GoInt32)) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L52"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt32; } = { _0 : ((55296 : go.GoInt32) + (((_r >> (10i64 : go.GoUInt64) : go.GoInt32)) & (1023 : go.GoInt32) : go.GoInt32) : go.GoInt32), _1 : ((56320 : go.GoInt32) + (_r & (1023 : go.GoInt32) : go.GoInt32) : go.GoInt32) };
            _r1 = __tmp__._0;
            _r2 = __tmp__._1;
            __tmp__;
        };
    }
