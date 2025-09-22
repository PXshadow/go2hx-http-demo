package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function match(_pattern:go.GoString, _name:go.GoString):{ var _0 : Bool; var _1 : go.Error; } {
        var _matched = false, _err = (null : go.Error);
        var _err_8:go.Error = (null : go.Error);
        var _t_6:go.GoString = ("" : go.GoString);
        var _err_4:go.Error = (null : go.Error);
        var _ok_3:Bool = false;
        var patternBreak = false;
        var _err_9:go.Error = (null : go.Error);
        var _ok_7:Bool = false;
        var _i_5:go.GoInt = (0 : go.GoInt);
        var _t_2:go.GoString = ("" : go.GoString);
        var _chunk_1:go.GoString = ("" : go.GoString);
        var _star_0:Bool = false;
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 2658288i64;
                } else if (__value__ == (2658288i64)) {
                    0i64;
                    patternBreak = false;
                    _gotoNext = 2658298i64;
                } else if (__value__ == (2658298i64)) {
                    //"file:///#L0"
                    if (!patternBreak && (((_pattern.length) > (0 : go.GoInt) : Bool))) {
                        _gotoNext = 2658319i64;
                    } else {
                        _gotoNext = 2659604i64;
                    };
                } else if (__value__ == (2658319i64)) {
                    {
                        var __tmp__ = go._internal.path.Path__scanchunk._scanChunk(_pattern?.__copy__());
                        _star_0 = @:tmpset0 __tmp__._0;
                        _chunk_1 = @:tmpset0 __tmp__._1?.__copy__();
                        _pattern = @:tmpset0 __tmp__._2?.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L43"
                    if ((_star_0 && (_chunk_1 == (go.Go.str() : go.GoString)) : Bool)) {
                        _gotoNext = 2658425i64;
                    } else {
                        _gotoNext = 2658587i64;
                    };
                } else if (__value__ == (2658425i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L45"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_name?.__copy__(), (47 : go.GoUInt8)) < (0 : go.GoInt) : Bool), _1 : (null : go.Error) };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 2658587i64;
                } else if (__value__ == (2658587i64)) {
                    {
                        var __tmp__ = go._internal.path.Path__matchchunk._matchChunk(_chunk_1?.__copy__(), _name?.__copy__());
                        _t_2 = @:tmpset0 __tmp__._0?.__copy__();
                        _ok_3 = @:tmpset0 __tmp__._1;
                        _err_4 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L52"
                    if ((_ok_3 && (((_t_2.length == (0 : go.GoInt)) || ((_pattern.length) > (0 : go.GoInt) : Bool) : Bool)) : Bool)) {
                        _gotoNext = 2658825i64;
                    } else {
                        _gotoNext = 2658857i64;
                    };
                } else if (__value__ == (2658825i64)) {
                    _name = _t_2?.__copy__();
                    0i64;
                    _gotoNext = 2658298i64;
                } else if (__value__ == (2658857i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L56"
                    if (_err_4 != null) {
                        _gotoNext = 2658871i64;
                    } else {
                        _gotoNext = 2658900i64;
                    };
                } else if (__value__ == (2658871i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L57"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : _err_4 };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 2658900i64;
                } else if (__value__ == (2658900i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L59"
                    if (_star_0) {
                        _gotoNext = 2658908i64;
                    } else {
                        _gotoNext = 2659429i64;
                    };
                } else if (__value__ == (2658908i64)) {
                    _gotoNext = 2658974i64;
                } else if (__value__ == (2658974i64)) {
                    _i_5 = (0 : go.GoInt);
                    _gotoNext = 2658975i64;
                } else if (__value__ == (2658975i64)) {
                    //"file:///#L0"
                    if (((_i_5 < (_name.length) : Bool) && (_name[(_i_5 : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 2659024i64;
                    } else {
                        _gotoNext = 2659429i64;
                    };
                } else if (__value__ == (2659020i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L62"
                    _i_5++;
                    _gotoNext = 2658975i64;
                } else if (__value__ == (2659024i64)) {
                    {
                        var __tmp__ = go._internal.path.Path__matchchunk._matchChunk(_chunk_1?.__copy__(), (_name.__slice__((_i_5 + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__());
                        _t_6 = @:tmpset0 __tmp__._0?.__copy__();
                        _ok_7 = @:tmpset0 __tmp__._1;
                        _err_8 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L64"
                    if (_ok_7) {
                        _gotoNext = 2659084i64;
                    } else {
                        _gotoNext = 2659261i64;
                    };
                } else if (__value__ == (2659084i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L66"
                    if (((_pattern.length == (0 : go.GoInt)) && ((_t_6.length) > (0 : go.GoInt) : Bool) : Bool)) {
                        _gotoNext = 2659191i64;
                    } else {
                        _gotoNext = 2659220i64;
                    };
                } else if (__value__ == (2659191i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L62"
                    _i_5++;
                    _gotoNext = 2658975i64;
                } else if (__value__ == (2659220i64)) {
                    _name = _t_6?.__copy__();
                    _gotoNext = 2658298i64;
                } else if (__value__ == (2659261i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L72"
                    if (_err_8 != null) {
                        _gotoNext = 2659275i64;
                    } else {
                        _gotoNext = 2659020i64;
                    };
                } else if (__value__ == (2659275i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L73"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : _err_8 };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 2659020i64;
                } else if (__value__ == (2659429i64)) {
                    0i64;
                    _gotoNext = 2659429i64;
                    //"file:///#L0"
                    if (((_pattern.length) > (0 : go.GoInt) : Bool)) {
                        _gotoNext = 2659450i64;
                    } else {
                        _gotoNext = 2659582i64;
                    };
                } else if (__value__ == (2659450i64)) {
                    {
                        var __tmp__ = go._internal.path.Path__scanchunk._scanChunk(_pattern?.__copy__());
                        _chunk_1 = @:tmpset0 __tmp__._1?.__copy__();
                        _pattern = @:tmpset0 __tmp__._2?.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L81"
                    {
                        {
                            var __tmp__ = go._internal.path.Path__matchchunk._matchChunk(_chunk_1?.__copy__(), (go.Go.str() : go.GoString)?.__copy__());
                            _err_9 = @:tmpset0 __tmp__._2;
                        };
                        if (_err_9 != null) {
                            _gotoNext = 2659547i64;
                        } else {
                            _gotoNext = 2659429i64;
                        };
                    };
                } else if (__value__ == (2659547i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L82"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : _err_9 };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 2659429i64;
                } else if (__value__ == (2659582i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L85"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : (null : go.Error) };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 2658298i64;
                } else if (__value__ == (2659604i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L87"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : (_name.length) == ((0 : go.GoInt)), _1 : (null : go.Error) };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
