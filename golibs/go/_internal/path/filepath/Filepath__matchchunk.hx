package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _matchChunk(_chunk:go.GoString, _s:go.GoString):{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } {
        var _rest = ("" : go.GoString), _ok = false, _err = (null : go.Error);
        var _failed = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L128"
        while (((_chunk.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L129"
            if ((!_failed && (_s.length == (0 : go.GoInt)) : Bool)) {
                _failed = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L132"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = _chunk[(0 : go.GoInt)];
                        if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (91 : go.GoUInt8)))) {
                            var _r:go.GoInt32 = (0 : go.GoInt32);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L136"
                            if (!_failed) {
                                var _n:go.GoInt = (0 : go.GoInt);
                                {
                                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(_s?.__copy__());
                                    _r = @:tmpset0 __tmp__._0;
                                    _n = @:tmpset0 __tmp__._1;
                                };
                                _s = (_s.__slice__(_n) : go.GoString)?.__copy__();
                            };
                            _chunk = (_chunk.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                            var _negated = (false : Bool);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L144"
                            if ((((_chunk.length) > (0 : go.GoInt) : Bool) && (_chunk[(0 : go.GoInt)] == (94 : go.GoUInt8)) : Bool)) {
                                _negated = true;
                                _chunk = (_chunk.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                            };
                            var _match = (false : Bool);
                            var _nrange = (0 : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L151"
                            while (true) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L152"
                                if (((((_chunk.length) > (0 : go.GoInt) : Bool) && _chunk[(0 : go.GoInt)] == ((93 : go.GoUInt8)) : Bool) && (_nrange > (0 : go.GoInt) : Bool) : Bool)) {
                                    _chunk = (_chunk.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L154"
                                    break;
                                };
                                var _lo:go.GoInt32 = (0 : go.GoInt32), _hi:go.GoInt32 = (0 : go.GoInt32);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L157"
                                {
                                    {
                                        var __tmp__ = go._internal.path.filepath.Filepath__getesc._getEsc(_chunk?.__copy__());
                                        _lo = @:tmpset0 __tmp__._0;
                                        _chunk = @:tmpset0 __tmp__._1?.__copy__();
                                        _err = @:tmpset0 __tmp__._2;
                                    };
                                    if (_err != null) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L158"
                                        return {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false, _2 : _err };
                                            _rest = __tmp__._0;
                                            _ok = __tmp__._1;
                                            _err = __tmp__._2;
                                            __tmp__;
                                        };
                                    };
                                };
                                _hi = _lo;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L161"
                                if (_chunk[(0 : go.GoInt)] == ((45 : go.GoUInt8))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L162"
                                    {
                                        {
                                            var __tmp__ = go._internal.path.filepath.Filepath__getesc._getEsc((_chunk.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__());
                                            _hi = @:tmpset0 __tmp__._0;
                                            _chunk = @:tmpset0 __tmp__._1?.__copy__();
                                            _err = @:tmpset0 __tmp__._2;
                                        };
                                        if (_err != null) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L163"
                                            return {
                                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false, _2 : _err };
                                                _rest = __tmp__._0;
                                                _ok = __tmp__._1;
                                                _err = __tmp__._2;
                                                __tmp__;
                                            };
                                        };
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L166"
                                if (((_lo <= _r : Bool) && (_r <= _hi : Bool) : Bool)) {
                                    _match = true;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L169"
                                _nrange++;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L171"
                            if (_match == (_negated)) {
                                _failed = true;
                            };
                            break;
                            break;
                        } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (63 : go.GoUInt8)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L176"
                            if (!_failed) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L177"
                                if (_s[(0 : go.GoInt)] == ((47 : go.GoUInt8))) {
                                    _failed = true;
                                };
                                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(_s?.__copy__()), __0:go.GoInt32 = __tmp__._0, _n:go.GoInt = __tmp__._1;
                                _s = (_s.__slice__(_n) : go.GoString)?.__copy__();
                            };
                            _chunk = (_chunk.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                            break;
                            break;
                        } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (92 : go.GoUInt8)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L186"
                            if (true) {
                                _chunk = (_chunk.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L188"
                                if ((_chunk.length) == ((0 : go.GoInt))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L189"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false, _2 : go._internal.path.filepath.Filepath_errbadpattern.errBadPattern };
                                        _rest = __tmp__._0;
                                        _ok = __tmp__._1;
                                        _err = __tmp__._2;
                                        __tmp__;
                                    };
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L192"
                            @:fallthrough {
                                __switchIndex__ = 3;
                                __run__ = true;
                                continue;
                            };
                            break;
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L195"
                            if (!_failed) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L196"
                                if (_chunk[(0 : go.GoInt)] != (_s[((0 : go.GoInt) : go.GoInt)])) {
                                    _failed = true;
                                };
                                _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                            };
                            _chunk = (_chunk.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                            break;
                        };
                    };
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L204"
        if (_failed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L205"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false, _2 : (null : go.Error) };
                _rest = __tmp__._0;
                _ok = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L207"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : _s?.__copy__(), _1 : true, _2 : (null : go.Error) };
            _rest = __tmp__._0;
            _ok = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
