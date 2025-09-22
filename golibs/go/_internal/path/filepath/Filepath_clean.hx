package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function clean(_path:go.GoString):go.GoString {
        var _originalPath = (_path?.__copy__() : go.GoString);
        var _volLen = (go._internal.path.filepath.Filepath__volumenamelen._volumeNameLen(_path?.__copy__()) : go.GoInt);
        _path = (_path.__slice__(_volLen) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L103"
        if (_path == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L104"
            if ((((_volLen > (1 : go.GoInt) : Bool) && go._internal.os.Os_ispathseparator.isPathSeparator(_originalPath[(0 : go.GoInt)]) : Bool) && go._internal.os.Os_ispathseparator.isPathSeparator(_originalPath[(1 : go.GoInt)]) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L106"
                return go._internal.path.filepath.Filepath_fromslash.fromSlash(_originalPath?.__copy__())?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L108"
            return (_originalPath + ("." : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        var _rooted = (go._internal.os.Os_ispathseparator.isPathSeparator(_path[(0 : go.GoInt)]) : Bool);
        var _n = (_path.length : go.GoInt);
        var _out = ({ _path : _path?.__copy__(), _volAndPath : _originalPath?.__copy__(), _volLen : _volLen } : go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf);
        var __tv0 = (0 : go.GoInt), __tv1 = (0 : go.GoInt);
var _dotdot = __tv1, _r = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L120"
        if (_rooted) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L121"
            _out._append((47 : go.GoUInt8));
            {
                final __tmp__0 = (1 : go.GoInt);
                final __tmp__1 = (1 : go.GoInt);
                _r = @:binopAssign __tmp__0;
                _dotdot = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L125"
        while ((_r < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L126"
            if (go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_r : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L129"
                _r++;
            } else if (((_path[(_r : go.GoInt)] == (46 : go.GoUInt8)) && ((((_r + (1 : go.GoInt) : go.GoInt) == _n) || go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_r + (1 : go.GoInt) : go.GoInt)]) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L132"
                _r++;
            } else if (((_path[(_r : go.GoInt)] == ((46 : go.GoUInt8)) && _path[(_r + (1 : go.GoInt) : go.GoInt)] == ((46 : go.GoUInt8)) : Bool) && ((((_r + (2 : go.GoInt) : go.GoInt) == _n) || go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_r + (2 : go.GoInt) : go.GoInt)]) : Bool)) : Bool)) {
                _r = (_r + ((2 : go.GoInt)) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L136"
                if ((_out._w > _dotdot : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L139"
                    _out._w--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L140"
                    while (((_out._w > _dotdot : Bool) && !go._internal.os.Os_ispathseparator.isPathSeparator(_out._index(_out._w)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L141"
                        _out._w--;
                    };
                } else if (!_rooted) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L145"
                    if ((_out._w > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L146"
                        _out._append((47 : go.GoUInt8));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L148"
                    _out._append((46 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L149"
                    _out._append((46 : go.GoUInt8));
                    _dotdot = _out._w;
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L155"
                if (((_rooted && _out._w != ((1 : go.GoInt)) : Bool) || (!_rooted && _out._w != ((0 : go.GoInt)) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L156"
                    _out._append((47 : go.GoUInt8));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L159"
                while (((_r < _n : Bool) && !go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_r : go.GoInt)]) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L160"
                    _out._append(_path[(_r : go.GoInt)]);
                    _r++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L166"
        if (_out._w == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L167"
            _out._append((46 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L170"
        if (((false && _out._volLen == ((0 : go.GoInt)) : Bool) && (_out._buf != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L174"
            if (_out._buf != null) for (__0 => _c in _out._buf) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L175"
                if (go._internal.os.Os_ispathseparator.isPathSeparator(_c)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L176"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L178"
                if (_c == ((58 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L179"
                    _out._prepend((46 : go.GoUInt8), (47 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L180"
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L185"
        return go._internal.path.filepath.Filepath_fromslash.fromSlash(_out._string()?.__copy__())?.__copy__();
    }
