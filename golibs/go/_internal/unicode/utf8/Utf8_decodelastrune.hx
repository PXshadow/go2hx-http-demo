package go._internal.unicode.utf8;
function decodeLastRune(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt32; var _1 : go.GoInt; } {
        var _r = (0 : go.GoInt32), _size = (0 : go.GoInt);
        var _end = (_p.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L249"
        if (_end == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L250"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (0 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _start = (_end - (1 : go.GoInt) : go.GoInt);
        _r = (_p[(_start : go.GoInt)] : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L254"
        if ((_r < (128 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L255"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : _r, _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        var _lim = (_end - (4 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L261"
        if ((_lim < (0 : go.GoInt) : Bool)) {
            _lim = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L264"
        {
            _start--;
            while ((_start >= _lim : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L265"
                if (go._internal.unicode.utf8.Utf8_runestart.runeStart(_p[(_start : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L266"
                    break;
                };
                _start--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L269"
        if ((_start < (0 : go.GoInt) : Bool)) {
            _start = (0 : go.GoInt);
        };
        {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_p.__slice__(_start, _end) : go.Slice<go.GoUInt8>));
            _r = @:tmpset0 __tmp__._0;
            _size = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L273"
        if ((_start + _size : go.GoInt) != (_end)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L274"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : (65533 : go.GoInt32), _1 : (1 : go.GoInt) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L276"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; } = { _0 : _r, _1 : _size };
            _r = __tmp__._0;
            _size = __tmp__._1;
            __tmp__;
        };
    }
