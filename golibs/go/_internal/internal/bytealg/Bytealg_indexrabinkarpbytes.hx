package go._internal.internal.bytealg;
function indexRabinKarpBytes(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.GoInt {
        var __tmp__ = go._internal.internal.bytealg.Bytealg_hashstrbytes.hashStrBytes(_sep), _hashsep:go.GoUInt32 = __tmp__._0, _pow:go.GoUInt32 = __tmp__._1;
        var _n = (_sep.length : go.GoInt);
        var _h:go.GoUInt32 = (0 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L109"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                _h = ((_h * (16777619u32 : go.GoUInt32) : go.GoUInt32) + (_s[(_i : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L112"
        if (((_h == _hashsep) && go._internal.internal.bytealg.Bytealg_equal.equal((_s.__slice__(0, _n) : go.Slice<go.GoUInt8>), _sep) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L113"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L115"
        {
            var _i = (_n : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                _h = (_h * ((16777619u32 : go.GoUInt32)) : go.GoUInt32);
                _h = (_h + ((_s[(_i : go.GoInt)] : go.GoUInt32)) : go.GoUInt32);
                _h = (_h - ((_pow * (_s[(_i - _n : go.GoInt)] : go.GoUInt32) : go.GoUInt32)) : go.GoUInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L119"
                _i++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L120"
                if (((_h == _hashsep) && go._internal.internal.bytealg.Bytealg_equal.equal((_s.__slice__((_i - _n : go.GoInt), _i) : go.Slice<go.GoUInt8>), _sep) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L121"
                    return (_i - _n : go.GoInt);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L124"
        return (-1 : go.GoInt);
    }
