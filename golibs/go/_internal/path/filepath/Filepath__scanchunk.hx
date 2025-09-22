package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _scanChunk(_pattern:go.GoString):{ var _0 : Bool; var _1 : go.GoString; var _2 : go.GoString; } {
        var _star = false, _chunk = ("" : go.GoString), _rest = ("" : go.GoString);
        var scanBreak = false;
        var _i_272:go.GoInt = (0 : go.GoInt);
        var _inrange_271:Bool = false;
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    0i64;
                    _gotoNext = 4798607i64;
                } else if (__value__ == (4798607i64)) {
                    //"file:///#L0"
                    if ((((_pattern.length) > (0 : go.GoInt) : Bool) && (_pattern[(0 : go.GoInt)] == (42 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 4798649i64;
                    } else {
                        _gotoNext = 4798693i64;
                    };
                } else if (__value__ == (4798649i64)) {
                    _pattern = (_pattern.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                    _star = true;
                    _gotoNext = 4798607i64;
                } else if (__value__ == (4798693i64)) {
                    _inrange_271 = false;
                    _gotoNext = 4798721i64;
                } else if (__value__ == (4798721i64)) {
                    _gotoNext = 4798727i64;
                } else if (__value__ == (4798727i64)) {
                    _i_272 = (0 : go.GoInt);
                    scanBreak = false;
                    _gotoNext = 4798728i64;
                } else if (__value__ == (4798728i64)) {
                    //"file:///#L0"
                    if (!scanBreak && ((_i_272 < (_pattern.length) : Bool))) {
                        _gotoNext = 4798761i64;
                    } else {
                        _gotoNext = 4799053i64;
                    };
                } else if (__value__ == (4798757i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L98"
                    _i_272++;
                    _gotoNext = 4798728i64;
                } else if (__value__ == (4798761i64)) {
                    _gotoNext = 4798765i64;
                } else if (__value__ == (4798765i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L99"
                    {
                        final __value__ = _pattern[(_i_272 : go.GoInt)];
                        if (__value__ == ((92 : go.GoUInt8))) {
                            _gotoNext = 4798787i64;
                        } else if (__value__ == ((91 : go.GoUInt8))) {
                            _gotoNext = 4798937i64;
                        } else if (__value__ == ((93 : go.GoUInt8))) {
                            _gotoNext = 4798967i64;
                        } else if (__value__ == ((42 : go.GoUInt8))) {
                            _gotoNext = 4798998i64;
                        } else {
                            _gotoNext = 4798757i64;
                        };
                    };
                } else if (__value__ == (4798787i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L101"
                    if (true) {
                        _gotoNext = 4798830i64;
                    } else {
                        _gotoNext = 4798757i64;
                    };
                } else if (__value__ == (4798830i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L103"
                    if (((_i_272 + (1 : go.GoInt) : go.GoInt) < (_pattern.length) : Bool)) {
                        _gotoNext = 4798913i64;
                    } else {
                        _gotoNext = 4798757i64;
                    };
                } else if (__value__ == (4798913i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L104"
                    _i_272++;
                    _gotoNext = 4798757i64;
                } else if (__value__ == (4798937i64)) {
                    _inrange_271 = true;
                    _gotoNext = 4798757i64;
                } else if (__value__ == (4798967i64)) {
                    _inrange_271 = false;
                    _gotoNext = 4798757i64;
                } else if (__value__ == (4798998i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L112"
                    if (!_inrange_271) {
                        _gotoNext = 4799023i64;
                    } else {
                        _gotoNext = 4798757i64;
                    };
                } else if (__value__ == (4799023i64)) {
                    scanBreak = true;
                    _gotoNext = 4798728i64;
                } else if (__value__ == (4799053i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L117"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoString; var _2 : go.GoString; } = { _0 : _star, _1 : (_pattern.__slice__((0 : go.GoInt), _i_272) : go.GoString)?.__copy__(), _2 : (_pattern.__slice__(_i_272) : go.GoString)?.__copy__() };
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
