package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function clean(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L71"
        if (_path == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L72"
            return ("." : go.GoString);
        };
        var _rooted = (_path[(0 : go.GoInt)] == ((47 : go.GoUInt8)) : Bool);
        var _n = (_path.length : go.GoInt);
        var _out = ({ _s : _path?.__copy__() } : go._internal.path.Path_t_lazybuf.T_lazybuf);
        var __tv0 = (0 : go.GoInt), __tv1 = (0 : go.GoInt);
var _dotdot = __tv1, _r = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L85"
        if (_rooted) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L86"
            _out._append((47 : go.GoUInt8));
            {
                final __tmp__0 = (1 : go.GoInt);
                final __tmp__1 = (1 : go.GoInt);
                _r = @:binopAssign __tmp__0;
                _dotdot = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L90"
        while ((_r < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L91"
            if (_path[(_r : go.GoInt)] == ((47 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L94"
                _r++;
            } else if (((_path[(_r : go.GoInt)] == (46 : go.GoUInt8)) && ((((_r + (1 : go.GoInt) : go.GoInt) == _n) || (_path[(_r + (1 : go.GoInt) : go.GoInt)] == (47 : go.GoUInt8)) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L97"
                _r++;
            } else if (((_path[(_r : go.GoInt)] == ((46 : go.GoUInt8)) && _path[(_r + (1 : go.GoInt) : go.GoInt)] == ((46 : go.GoUInt8)) : Bool) && ((((_r + (2 : go.GoInt) : go.GoInt) == _n) || (_path[(_r + (2 : go.GoInt) : go.GoInt)] == (47 : go.GoUInt8)) : Bool)) : Bool)) {
                _r = (_r + ((2 : go.GoInt)) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L101"
                if ((_out._w > _dotdot : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L104"
                    _out._w--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L105"
                    while (((_out._w > _dotdot : Bool) && (_out._index(_out._w) != (47 : go.GoUInt8)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L106"
                        _out._w--;
                    };
                } else if (!_rooted) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L110"
                    if ((_out._w > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L111"
                        _out._append((47 : go.GoUInt8));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L113"
                    _out._append((46 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L114"
                    _out._append((46 : go.GoUInt8));
                    _dotdot = _out._w;
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L120"
                if (((_rooted && _out._w != ((1 : go.GoInt)) : Bool) || (!_rooted && _out._w != ((0 : go.GoInt)) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L121"
                    _out._append((47 : go.GoUInt8));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L124"
                while (((_r < _n : Bool) && (_path[(_r : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L125"
                    _out._append(_path[(_r : go.GoInt)]);
                    _r++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L131"
        if (_out._w == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L132"
            return ("." : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L135"
        return _out._string()?.__copy__();
    }
