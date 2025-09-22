package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function match(_pattern:go.GoString, _name:go.GoString):{ var _0 : Bool; var _1 : go.Error; } {
        var _matched = false, _err = (null : go.Error);
        var patternBreak = false;
        var _err_270:go.Error = (null : go.Error);
        var _i_267:go.GoInt = (0 : go.GoInt);
        var _ok_265:Bool = false;
        var _star_262:Bool = false;
        var _ok_269:Bool = false;
        var _t_268:go.GoString = ("" : go.GoString);
        var _err_266:go.Error = (null : go.Error);
        var _t_264:go.GoString = ("" : go.GoString);
        var _chunk_263:go.GoString = ("" : go.GoString);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 4797344i64;
                } else if (__value__ == (4797344i64)) {
                    0i64;
                    patternBreak = false;
                    _gotoNext = 4797354i64;
                } else if (__value__ == (4797354i64)) {
                    //"file:///#L0"
                    if (!patternBreak && (((_pattern.length) > (0 : go.GoInt) : Bool))) {
                        _gotoNext = 4797375i64;
                    } else {
                        _gotoNext = 4798405i64;
                    };
                } else if (__value__ == (4797375i64)) {
                    {
                        var __tmp__ = go._internal.path.filepath.Filepath__scanchunk._scanChunk(_pattern?.__copy__());
                        _star_262 = @:tmpset0 __tmp__._0;
                        _chunk_263 = @:tmpset0 __tmp__._1?.__copy__();
                        _pattern = @:tmpset0 __tmp__._2?.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L49"
                    if ((_star_262 && (_chunk_263 == (go.Go.str() : go.GoString)) : Bool)) {
                        _gotoNext = 4797481i64;
                    } else {
                        _gotoNext = 4797647i64;
                    };
                } else if (__value__ == (4797481i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L51"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : !go._internal.strings.Strings_contains.contains(_name?.__copy__(), ((47 : go.GoInt32) : go.GoString)), _1 : (null : go.Error) };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 4797647i64;
                } else if (__value__ == (4797647i64)) {
                    {
                        var __tmp__ = go._internal.path.filepath.Filepath__matchchunk._matchChunk(_chunk_263?.__copy__(), _name?.__copy__());
                        _t_264 = @:tmpset0 __tmp__._0?.__copy__();
                        _ok_265 = @:tmpset0 __tmp__._1;
                        _err_266 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L58"
                    if ((_ok_265 && (((_t_264.length == (0 : go.GoInt)) || ((_pattern.length) > (0 : go.GoInt) : Bool) : Bool)) : Bool)) {
                        _gotoNext = 4797885i64;
                    } else {
                        _gotoNext = 4797917i64;
                    };
                } else if (__value__ == (4797885i64)) {
                    _name = _t_264?.__copy__();
                    0i64;
                    _gotoNext = 4797354i64;
                } else if (__value__ == (4797917i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L62"
                    if (_err_266 != null) {
                        _gotoNext = 4797931i64;
                    } else {
                        _gotoNext = 4797960i64;
                    };
                } else if (__value__ == (4797931i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L63"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : _err_266 };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 4797960i64;
                } else if (__value__ == (4797960i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L65"
                    if (_star_262) {
                        _gotoNext = 4797968i64;
                    } else {
                        _gotoNext = 4798383i64;
                    };
                } else if (__value__ == (4797968i64)) {
                    _gotoNext = 4798034i64;
                } else if (__value__ == (4798034i64)) {
                    _i_267 = (0 : go.GoInt);
                    _gotoNext = 4798035i64;
                } else if (__value__ == (4798035i64)) {
                    //"file:///#L0"
                    if (((_i_267 < (_name.length) : Bool) && (_name[(_i_267 : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 4798090i64;
                    } else {
                        _gotoNext = 4798383i64;
                    };
                } else if (__value__ == (4798086i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L68"
                    _i_267++;
                    _gotoNext = 4798035i64;
                } else if (__value__ == (4798090i64)) {
                    {
                        var __tmp__ = go._internal.path.filepath.Filepath__matchchunk._matchChunk(_chunk_263?.__copy__(), (_name.__slice__((_i_267 + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__());
                        _t_268 = @:tmpset0 __tmp__._0?.__copy__();
                        _ok_269 = @:tmpset0 __tmp__._1;
                        _err_270 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L70"
                    if (_ok_269) {
                        _gotoNext = 4798150i64;
                    } else {
                        _gotoNext = 4798327i64;
                    };
                } else if (__value__ == (4798150i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L72"
                    if (((_pattern.length == (0 : go.GoInt)) && ((_t_268.length) > (0 : go.GoInt) : Bool) : Bool)) {
                        _gotoNext = 4798257i64;
                    } else {
                        _gotoNext = 4798286i64;
                    };
                } else if (__value__ == (4798257i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L68"
                    _i_267++;
                    _gotoNext = 4798035i64;
                } else if (__value__ == (4798286i64)) {
                    _name = _t_268?.__copy__();
                    _gotoNext = 4797354i64;
                } else if (__value__ == (4798327i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L78"
                    if (_err_270 != null) {
                        _gotoNext = 4798341i64;
                    } else {
                        _gotoNext = 4798086i64;
                    };
                } else if (__value__ == (4798341i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L79"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : _err_270 };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 4798086i64;
                } else if (__value__ == (4798383i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L83"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : (null : go.Error) };
                        _matched = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 4797354i64;
                } else if (__value__ == (4798405i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L85"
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
