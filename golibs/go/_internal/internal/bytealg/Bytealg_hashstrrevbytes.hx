package go._internal.internal.bytealg;
function hashStrRevBytes(_sep:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } {
        var _hash = ((0u32 : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L72"
        {
            var _i = ((_sep.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                _hash = ((_hash * (16777619u32 : go.GoUInt32) : go.GoUInt32) + (_sep[(_i : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
                _i--;
            };
        };
        var _pow:go.GoUInt32 = (1u32 : go.GoUInt32), _sq:go.GoUInt32 = (16777619u32 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L76"
        {
            var _i = (_sep.length : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L77"
                if ((_i & (1 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                    _pow = (_pow * (_sq) : go.GoUInt32);
                };
_sq = (_sq * (_sq) : go.GoUInt32);
                _i = (_i >> ((1i64 : go.GoUInt64)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L82"
        return { _0 : _hash, _1 : _pow };
    }
