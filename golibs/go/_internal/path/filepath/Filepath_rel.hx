package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function rel(_basepath:go.GoString, _targpath:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _baseVol = (go._internal.path.filepath.Filepath_volumename.volumeName(_basepath?.__copy__())?.__copy__() : go.GoString);
        var _targVol = (go._internal.path.filepath.Filepath_volumename.volumeName(_targpath?.__copy__())?.__copy__() : go.GoString);
        var _base = (go._internal.path.filepath.Filepath_clean.clean(_basepath?.__copy__())?.__copy__() : go.GoString);
        var _targ = (go._internal.path.filepath.Filepath_clean.clean(_targpath?.__copy__())?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L336"
        if (go._internal.path.filepath.Filepath__sameword._sameWord(_targ?.__copy__(), _base?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L337"
            return { _0 : ("." : go.GoString), _1 : (null : go.Error) };
        };
        _base = (_base.__slice__((_baseVol.length)) : go.GoString)?.__copy__();
        _targ = (_targ.__slice__((_targVol.length)) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L341"
        if (_base == (("." : go.GoString))) {
            _base = (go.Go.str() : go.GoString)?.__copy__();
        } else if (((_base == (go.Go.str() : go.GoString)) && (go._internal.path.filepath.Filepath__volumenamelen._volumeNameLen(_baseVol?.__copy__()) > (2 : go.GoInt) : Bool) : Bool)) {
            _base = ((47 : go.GoInt32) : go.GoString);
        };
        var _baseSlashed = (((_base.length) > (0 : go.GoInt) : Bool) && (_base[(0 : go.GoInt)] == (47 : go.GoUInt8)) : Bool);
        var _targSlashed = (((_targ.length) > (0 : go.GoInt) : Bool) && (_targ[(0 : go.GoInt)] == (47 : go.GoUInt8)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L351"
        if (((_baseSlashed != _targSlashed) || !go._internal.path.filepath.Filepath__sameword._sameWord(_baseVol?.__copy__(), _targVol?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L352"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_((((("Rel: can\'t make " : go.GoString) + _targpath?.__copy__() : go.GoString) + (" relative to " : go.GoString)?.__copy__() : go.GoString) + _basepath?.__copy__() : go.GoString)?.__copy__()) };
        };
        var _bl = (_base.length : go.GoInt);
        var _tl = (_targ.length : go.GoInt);
        var _b0:go.GoInt = (0 : go.GoInt), _bi:go.GoInt = (0 : go.GoInt), _t0:go.GoInt = (0 : go.GoInt), _ti:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L358"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L359"
            while (((_bi < _bl : Bool) && (_base[(_bi : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L360"
                _bi++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L362"
            while (((_ti < _tl : Bool) && (_targ[(_ti : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L363"
                _ti++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L365"
            if (!go._internal.path.filepath.Filepath__sameword._sameWord((_targ.__slice__(_t0, _ti) : go.GoString)?.__copy__(), (_base.__slice__(_b0, _bi) : go.GoString)?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L366"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L368"
            if ((_bi < _bl : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L369"
                _bi++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L371"
            if ((_ti < _tl : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L372"
                _ti++;
            };
            _b0 = _bi;
            _t0 = _ti;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L377"
        if ((_base.__slice__(_b0, _bi) : go.GoString) == ((".." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L378"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_((((("Rel: can\'t make " : go.GoString) + _targpath?.__copy__() : go.GoString) + (" relative to " : go.GoString)?.__copy__() : go.GoString) + _basepath?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L380"
        if (_b0 != (_bl)) {
            var _seps = (go._internal.strings.Strings_count.count((_base.__slice__(_b0, _bl) : go.GoString)?.__copy__(), ((47 : go.GoInt32) : go.GoString)) : go.GoInt);
            var _size = ((2 : go.GoInt) + (_seps * (3 : go.GoInt) : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L384"
            if (_tl != (_t0)) {
                _size = (_size + ((((1 : go.GoInt) + _tl : go.GoInt) - _t0 : go.GoInt)) : go.GoInt);
            };
            var _buf = (new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            var _n = (_buf.__copyTo__((".." : go.GoString)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L389"
            {
                var _i = (0 : go.GoInt);
                while ((_i < _seps : Bool)) {
                    _buf[(_n : go.GoInt)] = (47 : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L391"
                    (_buf.__slice__((_n + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((".." : go.GoString));
_n = (_n + ((3 : go.GoInt)) : go.GoInt);
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L394"
            if (_t0 != (_tl)) {
                _buf[(_n : go.GoInt)] = (47 : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L396"
                (_buf.__slice__((_n + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((_targ.__slice__(_t0) : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L398"
            return { _0 : (_buf : go.GoString)?.__copy__(), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L400"
        return { _0 : (_targ.__slice__(_t0) : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
