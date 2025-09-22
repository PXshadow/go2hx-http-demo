package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function lastIndex(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.GoInt {
        var _n = (_sep.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L111"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L113"
            return (_s.length);
        } else if (_n == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L115"
            return go._internal.bytes.Bytes_lastindexbyte.lastIndexByte(_s, _sep[(0 : go.GoInt)]);
        } else if (_n == ((_s.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L117"
            if (go._internal.bytes.Bytes_equal.equal(_s, _sep)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L118"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L120"
            return (-1 : go.GoInt);
        } else if ((_n > (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L122"
            return (-1 : go.GoInt);
        };
        var __tmp__ = go._internal.internal.bytealg.Bytealg_hashstrrevbytes.hashStrRevBytes(_sep), _hashss:go.GoUInt32 = __tmp__._0, _pow:go.GoUInt32 = __tmp__._1;
        var _last = ((_s.length) - _n : go.GoInt);
        var _h:go.GoUInt32 = (0 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L128"
        {
            var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= _last : Bool)) {
                _h = ((_h * (16777619u32 : go.GoUInt32) : go.GoUInt32) + (_s[(_i : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L131"
        if (((_h == _hashss) && go._internal.bytes.Bytes_equal.equal((_s.__slice__(_last) : go.Slice<go.GoUInt8>), _sep) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L132"
            return _last;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L134"
        {
            var _i = (_last - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                _h = (_h * ((16777619u32 : go.GoUInt32)) : go.GoUInt32);
_h = (_h + ((_s[(_i : go.GoInt)] : go.GoUInt32)) : go.GoUInt32);
_h = (_h - ((_pow * (_s[(_i + _n : go.GoInt)] : go.GoUInt32) : go.GoUInt32)) : go.GoUInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L138"
                if (((_h == _hashss) && go._internal.bytes.Bytes_equal.equal((_s.__slice__(_i, (_i + _n : go.GoInt)) : go.Slice<go.GoUInt8>), _sep) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L139"
                    return _i;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L142"
        return (-1 : go.GoInt);
    }
