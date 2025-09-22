package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _globWithLimit(_pattern:go.GoString, _depth:go.GoInt):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        var _matches = (null : go.Slice<go.GoString>), _err = (null : go.Error);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L249"
        if (_depth == ((10000 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L250"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : go._internal.path.filepath.Filepath_errbadpattern.errBadPattern };
                _matches = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L254"
        {
            var __tmp__ = go._internal.path.filepath.Filepath_match.match(_pattern?.__copy__(), (go.Go.str() : go.GoString)?.__copy__()), __0:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L255"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : _err };
                    _matches = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L257"
        if (!go._internal.path.filepath.Filepath__hasmeta._hasMeta(_pattern?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L258"
            {
                {
                    var __tmp__ = go._internal.os.Os_lstat.lstat(_pattern?.__copy__());
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L259"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Error) };
                        _matches = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L261"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (new go.Slice<go.GoString>(1, 1, ...[_pattern?.__copy__()]).__setString__() : go.Slice<go.GoString>), _1 : (null : go.Error) };
                _matches = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.path.filepath.Filepath_split.split(_pattern?.__copy__()), _dir:go.GoString = __tmp__._0, _file:go.GoString = __tmp__._1;
        var _volumeLen = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L266"
        if (false) {
            {
                var __tmp__ = go._internal.path.filepath.Filepath__cleanglobpathwindows._cleanGlobPathWindows(_dir?.__copy__());
                _volumeLen = @:tmpset0 __tmp__._0;
                _dir = @:tmpset0 __tmp__._1?.__copy__();
            };
        } else {
            _dir = go._internal.path.filepath.Filepath__cleanglobpath._cleanGlobPath(_dir?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L272"
        if (!go._internal.path.filepath.Filepath__hasmeta._hasMeta((_dir.__slice__(_volumeLen) : go.GoString)?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L273"
            return go._internal.path.filepath.Filepath__glob._glob(_dir?.__copy__(), _file?.__copy__(), (null : go.Slice<go.GoString>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L277"
        if (_dir == (_pattern)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L278"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : go._internal.path.filepath.Filepath_errbadpattern.errBadPattern };
                _matches = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _m:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
        {
            var __tmp__ = go._internal.path.filepath.Filepath__globwithlimit._globWithLimit(_dir?.__copy__(), (_depth + (1 : go.GoInt) : go.GoInt));
            _m = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L283"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L284"
            return { _0 : _matches, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L286"
        if (_m != null) for (__1 => _d in _m) {
            {
                var __tmp__ = go._internal.path.filepath.Filepath__glob._glob(_d?.__copy__(), _file?.__copy__(), _matches);
                _matches = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L288"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L289"
                return { _0 : _matches, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L292"
        return { _0 : _matches, _1 : _err };
    }
