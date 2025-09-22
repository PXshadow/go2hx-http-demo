package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function join(_s:go.Slice<go.Slice<go.GoUInt8>>, _sep:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L529"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L530"
            return (new go.Slice<go.GoUInt8>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L532"
        if ((_s.length) == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L534"
            return ((null : go.Slice<go.GoUInt8>).__append__(...(_s[(0 : go.GoInt)] : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L538"
        if (((_sep.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L539"
            if (((_sep.length) >= ((2147483647 : go.GoInt) / (((_s.length) - (1 : go.GoInt) : go.GoInt)) : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L540"
                throw new go.AnyInterface(("bytes: Join output length overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            _n = (_n + (((_sep.length) * (((_s.length) - (1 : go.GoInt) : go.GoInt)) : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L544"
        if (_s != null) for (__0 => _v in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L545"
            if (((_v.length) > ((2147483647 : go.GoInt) - _n : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L546"
                throw new go.AnyInterface(("bytes: Join output length overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            _n = (_n + ((_v.length)) : go.GoInt);
        };
        var _b = go._internal.internal.bytealg.Bytealg_makenozero.makeNoZero(_n);
        var _bp = (_b.__copyTo__(_s[(0 : go.GoInt)]) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L553"
        if ((_s.__slice__((1 : go.GoInt)) : go.Slice<go.Slice<go.GoUInt8>>) != null) for (__1 => _v in (_s.__slice__((1 : go.GoInt)) : go.Slice<go.Slice<go.GoUInt8>>)) {
            _bp = (_bp + ((_b.__slice__(_bp) : go.Slice<go.GoUInt8>).__copyTo__(_sep)) : go.GoInt);
            _bp = (_bp + ((_b.__slice__(_bp) : go.Slice<go.GoUInt8>).__copyTo__(_v)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L557"
        return _b;
    }
