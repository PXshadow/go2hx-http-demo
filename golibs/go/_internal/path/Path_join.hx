package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function join(_elem:haxe.Rest<go.GoString>):go.GoString {
        var _elem = new go.Slice<go.GoString>(_elem.length, 0, ..._elem);
        var _size = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L164"
        if (_elem != null) for (__0 => _e in _elem) {
            _size = (_size + ((_e.length)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L167"
        if (_size == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L168"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((_size + (_elem.length) : go.GoInt) - (1 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L171"
        if (_elem != null) for (__1 => _e in _elem) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L172"
            if ((((_buf.length) > (0 : go.GoInt) : Bool) || (_e != (go.Go.str() : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L173"
                if (((_buf.length) > (0 : go.GoInt) : Bool)) {
                    _buf = (_buf.__append__((47 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                };
                _buf = (_buf.__append__(...(_e : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L179"
        return go._internal.path.Path_clean.clean((_buf : go.GoString)?.__copy__())?.__copy__();
    }
