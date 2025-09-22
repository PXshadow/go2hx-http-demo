package go._internal.unicode.utf8;
function decodeLastRuneInString(_s:go.GoString):{ var _0 : go.GoInt32; var _1 : go.GoInt; } {
        var _r = (0 : go.GoInt32), _size = (0 : go.GoInt);
        var _end = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L289"
        if (_end == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L290"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (0 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _start = (_end - (1 : go.GoInt) : go.GoInt);
        _r = (_s[(_start : go.GoInt)] : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L294"
        if ((_r < (128 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L295"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : _r, _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _lim = (_end - (4 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L301"
        if ((_lim < (0 : go.GoInt) : Bool)) {
            _lim = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L304"
        {
            _start--;
            while ((_start >= _lim : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L305"
                if (go._internal.unicode.utf8.Utf8_runestart.runeStart(_s[(_start : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L306"
                    break;
                };
                _start--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L309"
        if ((_start < (0 : go.GoInt) : Bool)) {
            _start = (0 : go.GoInt);
        };
        {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_start, _end) : go.GoString)?.__copy__());
            _r = @:tmpset0 __tmp__._0;
            _size = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L313"
        if ((_start + _size : go.GoInt) != (_end)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L314"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L316"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : _r, _1 : _size };
            _r = __tmp__._0;
            _size = __tmp__._1;
            __tmp__;
        };
    }
