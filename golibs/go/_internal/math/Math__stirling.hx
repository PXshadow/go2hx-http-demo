package go._internal.math;
import go._internal.math.bits.Bits;
function _stirling(_x:go.GoFloat64):{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L101"
        if ((_x > (200 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L102"
            return { _0 : go._internal.math.Math_inf.inf((1 : go.GoInt)), _1 : (1 : go.GoFloat64) };
        };
        {};
        var _w = ((1 : go.GoFloat64) / _x : go.GoFloat64);
        _w = ((1 : go.GoFloat64) + (_w * ((((((((((((go._internal.math.Math___gams.__gamS[(0 : go.GoInt)] * _w : go.GoFloat64) + go._internal.math.Math___gams.__gamS[(1 : go.GoInt)] : go.GoFloat64)) * _w : go.GoFloat64) + go._internal.math.Math___gams.__gamS[(2 : go.GoInt)] : go.GoFloat64)) * _w : go.GoFloat64) + go._internal.math.Math___gams.__gamS[(3 : go.GoInt)] : go.GoFloat64)) * _w : go.GoFloat64) + go._internal.math.Math___gams.__gamS[(4 : go.GoInt)] : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        var _y1 = (go._internal.math.Math_exp.exp(_x) : go.GoFloat64);
        var _y2 = (1 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L112"
        if ((_x > (143.01608 : go.GoFloat64) : Bool)) {
            var _v = (go._internal.math.Math_pow.pow(_x, (((0.5 : go.GoFloat64) * _x : go.GoFloat64) - (0.25 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
            {
                final __tmp__0 = _v;
                final __tmp__1 = (_v / _y1 : go.GoFloat64);
                _y1 = @:binopAssign __tmp__0;
                _y2 = @:binopAssign __tmp__1;
            };
        } else {
            _y1 = (go._internal.math.Math_pow.pow(_x, (_x - (0.5 : go.GoFloat64) : go.GoFloat64)) / _y1 : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L118"
        return { _0 : _y1, _1 : (((2.5066282746310007 : go.GoFloat64) * _w : go.GoFloat64) * _y2 : go.GoFloat64) };
    }
