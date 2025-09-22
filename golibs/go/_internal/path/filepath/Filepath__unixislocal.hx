package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _unixIsLocal(_path:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L207"
        if ((go._internal.path.filepath.Filepath_isabs.isAbs(_path?.__copy__()) || (_path == (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L208"
            return false;
        };
        var _hasDots = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L211"
        {
            var _p = (_path?.__copy__() : go.GoString);
            while (_p != ((go.Go.str() : go.GoString))) {
                var _part:go.GoString = ("" : go.GoString);
                {
                    var __tmp__ = go._internal.strings.Strings_cut.cut(_p?.__copy__(), ("/" : go.GoString));
                    _part = @:tmpset0 __tmp__._0?.__copy__();
                    _p = @:tmpset0 __tmp__._1?.__copy__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L214"
                if (((_part == ("." : go.GoString)) || (_part == (".." : go.GoString)) : Bool)) {
                    _hasDots = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L216"
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L219"
        if (_hasDots) {
            _path = go._internal.path.filepath.Filepath_clean.clean(_path?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L222"
        if (((_path == (".." : go.GoString)) || go._internal.strings.Strings_hasprefix.hasPrefix(_path?.__copy__(), ("../" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L223"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L225"
        return true;
    }
