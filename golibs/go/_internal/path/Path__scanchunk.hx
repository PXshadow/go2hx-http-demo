package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function _scanChunk(_pattern:go.GoString):{ var _0 : Bool; var _1 : go.GoString; var _2 : go.GoString; } {
        var _star = false, _chunk = ("" : go.GoString), _rest = ("" : go.GoString);
        var scanBreak = false;
        var _i_11:go.GoInt = (0 : go.GoInt);
        var _inrange_10:Bool = false;
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    0i64;
                    _gotoNext = 2659806i64;
                } else if (__value__ == (2659806i64)) {
                    //"file:///#L0"
                    if ((((_pattern.length) > (0 : go.GoInt) : Bool) && (_pattern[(0 : go.GoInt)] == (42 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 2659848i64;
                    } else {
                        _gotoNext = 2659892i64;
                    };
                } else if (__value__ == (2659848i64)) {
                    _pattern = (_pattern.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                    _star = true;
                    _gotoNext = 2659806i64;
                } else if (__value__ == (2659892i64)) {
                    _inrange_10 = false;
                    _gotoNext = 2659920i64;
                } else if (__value__ == (2659920i64)) {
                    _gotoNext = 2659926i64;
                } else if (__value__ == (2659926i64)) {
                    _i_11 = (0 : go.GoInt);
                    scanBreak = false;
                    _gotoNext = 2659927i64;
                } else if (__value__ == (2659927i64)) {
                    //"file:///#L0"
                    if (!scanBreak && ((_i_11 < (_pattern.length) : Bool))) {
                        _gotoNext = 2659960i64;
                    } else {
                        _gotoNext = 2660209i64;
                    };
                } else if (__value__ == (2659956i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L100"
                    _i_11++;
                    _gotoNext = 2659927i64;
                } else if (__value__ == (2659960i64)) {
                    _gotoNext = 2659964i64;
                } else if (__value__ == (2659964i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L101"
                    {
                        final __value__ = _pattern[(_i_11 : go.GoInt)];
                        if (__value__ == ((92 : go.GoUInt8))) {
                            _gotoNext = 2659986i64;
                        } else if (__value__ == ((91 : go.GoUInt8))) {
                            _gotoNext = 2660093i64;
                        } else if (__value__ == ((93 : go.GoUInt8))) {
                            _gotoNext = 2660123i64;
                        } else if (__value__ == ((42 : go.GoUInt8))) {
                            _gotoNext = 2660154i64;
                        } else {
                            _gotoNext = 2659956i64;
                        };
                    };
                } else if (__value__ == (2659986i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L104"
                    if (((_i_11 + (1 : go.GoInt) : go.GoInt) < (_pattern.length) : Bool)) {
                        _gotoNext = 2660076i64;
                    } else {
                        _gotoNext = 2659956i64;
                    };
                } else if (__value__ == (2660076i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L105"
                    _i_11++;
                    _gotoNext = 2659956i64;
                } else if (__value__ == (2660093i64)) {
                    _inrange_10 = true;
                    _gotoNext = 2659956i64;
                } else if (__value__ == (2660123i64)) {
                    _inrange_10 = false;
                    _gotoNext = 2659956i64;
                } else if (__value__ == (2660154i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L112"
                    if (!_inrange_10) {
                        _gotoNext = 2660179i64;
                    } else {
                        _gotoNext = 2659956i64;
                    };
                } else if (__value__ == (2660179i64)) {
                    scanBreak = true;
                    _gotoNext = 2659927i64;
                } else if (__value__ == (2660209i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L117"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoString; var _2 : go.GoString; } = { _0 : _star, _1 : (_pattern.__slice__((0 : go.GoInt), _i_11) : go.GoString)?.__copy__(), _2 : (_pattern.__slice__(_i_11) : go.GoString)?.__copy__() };
                        _star = __tmp__._0;
                        _chunk = __tmp__._1;
                        _rest = __tmp__._2;
                        __tmp__;
                    };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
