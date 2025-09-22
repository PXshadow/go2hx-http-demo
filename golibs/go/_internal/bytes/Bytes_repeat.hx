package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function repeat(_b:go.Slice<go.GoUInt8>, _count:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L599"
        if (_count == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L600"
            return (new go.Slice<go.GoUInt8>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L606"
        if ((_count < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L607"
            throw new go.AnyInterface(("bytes: negative Repeat count" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L609"
        if (((_b.length) >= ((2147483647 : go.GoInt) / _count : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L610"
            throw new go.AnyInterface(("bytes: Repeat output length overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _n = ((_b.length) * _count : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L614"
        if ((_b.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L615"
            return (new go.Slice<go.GoUInt8>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        {};
        var _chunkMax = (_n : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L630"
        if ((_chunkMax > (8192 : go.GoInt) : Bool)) {
            _chunkMax = (((8192 : go.GoInt) / (_b.length) : go.GoInt) * (_b.length) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L632"
            if (_chunkMax == ((0 : go.GoInt))) {
                _chunkMax = (_b.length);
            };
        };
        var _nb = go._internal.internal.bytealg.Bytealg_makenozero.makeNoZero(_n);
        var _bp = (_nb.__copyTo__(_b) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L638"
        while ((_bp < _n : Bool)) {
            var _chunk = (_bp : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L640"
            if ((_chunk > _chunkMax : Bool)) {
                _chunk = _chunkMax;
            };
            _bp = (_bp + ((_nb.__slice__(_bp) : go.Slice<go.GoUInt8>).__copyTo__((_nb.__slice__(0, _chunk) : go.Slice<go.GoUInt8>))) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L645"
        return _nb;
    }
