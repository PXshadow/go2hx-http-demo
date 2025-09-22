package go._internal.internal.bytealg;
function indexRabinKarp(_s:go.GoString, _substr:go.GoString):go.GoInt {
        var __tmp__ = go._internal.internal.bytealg.Bytealg_hashstr.hashStr(_substr?.__copy__()), _hashss:go.GoUInt32 = __tmp__._0, _pow:go.GoUInt32 = __tmp__._1;
        var _n = (_substr.length : go.GoInt);
        var _h:go.GoUInt32 = (0 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L134"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                _h = ((_h * (16777619u32 : go.GoUInt32) : go.GoUInt32) + (_s[(_i : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L137"
        if (((_h == _hashss) && ((_s.__slice__(0, _n) : go.GoString) == _substr) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L138"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L140"
        {
            var _i = (_n : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                _h = (_h * ((16777619u32 : go.GoUInt32)) : go.GoUInt32);
                _h = (_h + ((_s[(_i : go.GoInt)] : go.GoUInt32)) : go.GoUInt32);
                _h = (_h - ((_pow * (_s[(_i - _n : go.GoInt)] : go.GoUInt32) : go.GoUInt32)) : go.GoUInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L144"
                _i++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L145"
                if (((_h == _hashss) && ((_s.__slice__((_i - _n : go.GoInt), _i) : go.GoString) == _substr) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L146"
                    return (_i - _n : go.GoInt);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/bytealg/bytealg.go#L149"
        return (-1 : go.GoInt);
    }
