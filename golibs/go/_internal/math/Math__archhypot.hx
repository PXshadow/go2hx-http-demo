package go._internal.math;
import go._internal.math.bits.Bits;
function _archHypot(_p:go.GoFloat64, _q:go.GoFloat64):go.GoFloat64 {
        if (go._internal.math.Math_isinf.isInf(_p, 0) || go._internal.math.Math_isinf.isInf(_q, 0)) return go._internal.math.Math_inf.inf(1);
        if (!std.Math.isFinite(_p.toBasic()) || std.Math.isNaN(_q.toBasic())) return go._internal.math.Math_nan.naN();
        _p = go._internal.math.Math_abs.abs(_p);
        _q = go._internal.math.Math_abs.abs(_q);
        if (_p < _q) {
            final temp = _p;
            _p = _q;
            _q = temp;
        };
        if (_p == 0) return 0;
        _q = _q / _p;
        return _p * go._internal.math.Math_sqrt.sqrt(1 + _q * _q);
    }
