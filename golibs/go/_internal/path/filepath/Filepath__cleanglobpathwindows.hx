package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _cleanGlobPathWindows(_path:go.GoString):{ var _0 : go.GoInt; var _1 : go.GoString; } {
        var _prefixLen = (0 : go.GoInt), _cleaned = ("" : go.GoString);
        var _vollen = (go._internal.path.filepath.Filepath__volumenamelen._volumeNameLen(_path?.__copy__()) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L311"
        if (_path == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L313"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; } = { _0 : (0 : go.GoInt), _1 : ("." : go.GoString) };
                _prefixLen = __tmp__._0;
                _cleaned = __tmp__._1;
                __tmp__;
            };
        } else if ((((_vollen + (1 : go.GoInt) : go.GoInt) == (_path.length)) && go._internal.os.Os_ispathseparator.isPathSeparator(_path[((_path.length) - (1 : go.GoInt) : go.GoInt)]) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L316"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; } = { _0 : (_vollen + (1 : go.GoInt) : go.GoInt), _1 : _path?.__copy__() };
                _prefixLen = __tmp__._0;
                _cleaned = __tmp__._1;
                __tmp__;
            };
        } else if (((_vollen == (_path.length)) && (_path.length == (2 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L318"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; } = { _0 : _vollen, _1 : (_path + ("." : go.GoString)?.__copy__() : go.GoString)?.__copy__() };
                _prefixLen = __tmp__._0;
                _cleaned = __tmp__._1;
                __tmp__;
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L320"
            if ((_vollen >= (_path.length) : Bool)) {
                _vollen = ((_path.length) - (1 : go.GoInt) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L323"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; } = { _0 : _vollen, _1 : (_path.__slice__((0 : go.GoInt), ((_path.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__() };
                _prefixLen = __tmp__._0;
                _cleaned = __tmp__._1;
                __tmp__;
            };
        };
    }
