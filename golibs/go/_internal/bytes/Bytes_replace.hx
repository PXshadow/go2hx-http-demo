package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function replace(_s:go.Slice<go.GoUInt8>, _old:go.Slice<go.GoUInt8>, _new_:go.Slice<go.GoUInt8>, _n:go.GoInt):go.Slice<go.GoUInt8> {
        var _m = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1132"
        if (_n != ((0 : go.GoInt))) {
            _m = go._internal.bytes.Bytes_count.count(_s, _old);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1136"
        if (_m == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1138"
            return ((null : go.Slice<go.GoUInt8>).__append__(...(_s : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1140"
        if (((_n < (0 : go.GoInt) : Bool) || (_m < _n : Bool) : Bool)) {
            _n = _m;
        };
        var _t = (new go.Slice<go.GoUInt8>(((_s.length) + (_n * (((_new_.length) - (_old.length) : go.GoInt)) : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _w = (0 : go.GoInt);
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1148"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _j = (_start : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1150"
                if ((_old.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1151"
                    if ((_i > (0 : go.GoInt) : Bool)) {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_s.__slice__(_start) : go.Slice<go.GoUInt8>)), __0:go.GoInt32 = __tmp__._0, _wid:go.GoInt = __tmp__._1;
                        _j = (_j + (_wid) : go.GoInt);
                    };
                } else {
                    _j = (_j + (go._internal.bytes.Bytes_index.index((_s.__slice__(_start) : go.Slice<go.GoUInt8>), _old)) : go.GoInt);
                };
_w = (_w + ((_t.__slice__(_w) : go.Slice<go.GoUInt8>).__copyTo__((_s.__slice__(_start, _j) : go.Slice<go.GoUInt8>))) : go.GoInt);
_w = (_w + ((_t.__slice__(_w) : go.Slice<go.GoUInt8>).__copyTo__(_new_)) : go.GoInt);
_start = (_j + (_old.length) : go.GoInt);
                _i++;
            };
        };
        _w = (_w + ((_t.__slice__(_w) : go.Slice<go.GoUInt8>).__copyTo__((_s.__slice__(_start) : go.Slice<go.GoUInt8>))) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1163"
        return (_t.__slice__((0 : go.GoInt), _w) : go.Slice<go.GoUInt8>);
    }
