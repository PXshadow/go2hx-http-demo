package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _quote(_s:go.GoString):go.GoString {
        var _buf = (new go.Slice<go.GoUInt8>((1 : go.GoInt).toBasic(), ((_s.length) + (2 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _buf[(0 : go.GoInt)] = (34 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L852"
        if (_s != null) for (_i => _c in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L853"
            if (((_c >= (128 : go.GoInt32) : Bool) || (_c < (32 : go.GoInt32) : Bool) : Bool)) {
                var _width:go.GoInt = (0 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L861"
                if (_c == ((65533 : go.GoInt32))) {
                    _width = (1 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L863"
                    if ((((_i + (2 : go.GoInt) : go.GoInt) < (_s.length) : Bool) && ((_s.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) == ((65533 : go.GoInt32) : go.GoString)) : Bool)) {
                        _width = (3 : go.GoInt);
                    };
                } else {
                    _width = ((_c : go.GoString).length);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L869"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < _width : Bool)) {
                        _buf = (_buf.__append__(...((("\\x" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
_buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[((_s[(_i + _j : go.GoInt)] >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
_buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[((_s[(_i + _j : go.GoInt)] & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                        _j++;
                    };
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L875"
                if (((_c == (34 : go.GoInt32)) || (_c == (92 : go.GoInt32)) : Bool)) {
                    _buf = (_buf.__append__((92 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                };
                _buf = (_buf.__append__(...((_c : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            };
        };
        _buf = (_buf.__append__((34 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L882"
        return (_buf : go.GoString)?.__copy__();
    }
