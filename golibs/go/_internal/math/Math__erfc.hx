package go._internal.math;
import go._internal.math.bits.Bits;
function _erfc(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L284"
        if (go._internal.math.Math_isnan.isNaN(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L286"
            return go._internal.math.Math_nan.naN();
        } else if (go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L288"
            return (0 : go.GoFloat64);
        } else if (go._internal.math.Math_isinf.isInf(_x, (-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L290"
            return (2 : go.GoFloat64);
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L293"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L297"
        if ((_x < (0.84375 : go.GoFloat64) : Bool)) {
            var _temp:go.GoFloat64 = (0 : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L299"
            if ((_x < (1.3877787807814457e-17 : go.GoFloat64) : Bool)) {
                _temp = _x;
            } else {
                var _z = (_x * _x : go.GoFloat64);
                var _r = ((0.12837916709551256 : go.GoFloat64) + (_z * (((-0.3250421072470015 : go.GoFloat64) + (_z * (((-0.02848174957559851 : go.GoFloat64) + (_z * (((-0.005770270296489442 : go.GoFloat64) + (_z * (-2.3763016656650163e-05 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                var _s = ((1 : go.GoFloat64) + (_z * (((0.39791722395915535 : go.GoFloat64) + (_z * (((0.0650222499887673 : go.GoFloat64) + (_z * (((0.005081306281875766 : go.GoFloat64) + (_z * (((0.00013249473800432164 : go.GoFloat64) + (_z * (-3.960228278775368e-06 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                var _y = (_r / _s : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L306"
                if ((_x < (0.25 : go.GoFloat64) : Bool)) {
                    _temp = (_x + (_x * _y : go.GoFloat64) : go.GoFloat64);
                } else {
                    _temp = ((0.5 : go.GoFloat64) + (((_x * _y : go.GoFloat64) + ((_x - (0.5 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L312"
            if (_sign) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L313"
                return ((1 : go.GoFloat64) + _temp : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L315"
            return ((1 : go.GoFloat64) - _temp : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L317"
        if ((_x < (1.25 : go.GoFloat64) : Bool)) {
            var _s = (_x - (1 : go.GoFloat64) : go.GoFloat64);
            var p = ((-0.0023621185607526594 : go.GoFloat64) + (_s * (((0.41485611868374833 : go.GoFloat64) + (_s * (((-0.3722078760357013 : go.GoFloat64) + (_s * (((0.31834661990116175 : go.GoFloat64) + (_s * (((-0.11089469428239668 : go.GoFloat64) + (_s * (((0.035478304325618236 : go.GoFloat64) + (_s * (-0.002166375594868791 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
            var q = ((1 : go.GoFloat64) + (_s * (((0.10642088040084423 : go.GoFloat64) + (_s * (((0.540397917702171 : go.GoFloat64) + (_s * (((0.07182865441419627 : go.GoFloat64) + (_s * (((0.12617121980876164 : go.GoFloat64) + (_s * (((0.01363708391202905 : go.GoFloat64) + (_s * (0.011984499846799107 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L321"
            if (_sign) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L322"
                return ((1.8450629115104675 : go.GoFloat64) + (p / q : go.GoFloat64) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L324"
            return ((0.15493708848953247 : go.GoFloat64) - (p / q : go.GoFloat64) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L327"
        if ((_x < (28 : go.GoFloat64) : Bool)) {
            var _s = ((1 : go.GoFloat64) / ((_x * _x : go.GoFloat64)) : go.GoFloat64);
            var r:go.GoFloat64 = (0 : go.GoFloat64), s:go.GoFloat64 = (0 : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L330"
            if ((_x < (2.857142857142857 : go.GoFloat64) : Bool)) {
                r = ((-0.009864944034847148 : go.GoFloat64) + (_s * (((-0.6938585727071818 : go.GoFloat64) + (_s * (((-10.558626225323291 : go.GoFloat64) + (_s * (((-62.375332450326006 : go.GoFloat64) + (_s * (((-162.39666946257347 : go.GoFloat64) + (_s * (((-184.60509290671104 : go.GoFloat64) + (_s * (((-81.2874355063066 : go.GoFloat64) + (_s * (-9.814329344169145 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                s = ((1 : go.GoFloat64) + (_s * (((19.651271667439257 : go.GoFloat64) + (_s * (((137.65775414351904 : go.GoFloat64) + (_s * (((434.56587747522923 : go.GoFloat64) + (_s * (((645.3872717332679 : go.GoFloat64) + (_s * (((429.00814002756783 : go.GoFloat64) + (_s * (((108.63500554177944 : go.GoFloat64) + (_s * (((6.570249770319282 : go.GoFloat64) + (_s * (-0.0604244152148581 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L334"
                if ((_sign && (_x > (6 : go.GoFloat64) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L335"
                    return (2 : go.GoFloat64);
                };
                r = ((-0.0098649429247001 : go.GoFloat64) + (_s * (((-0.799283237680523 : go.GoFloat64) + (_s * (((-17.757954917754752 : go.GoFloat64) + (_s * (((-160.63638485582192 : go.GoFloat64) + (_s * (((-637.5664433683896 : go.GoFloat64) + (_s * (((-1025.0951316110772 : go.GoFloat64) + (_s * (-483.5191916086514 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                s = ((1 : go.GoFloat64) + (_s * (((30.33806074348246 : go.GoFloat64) + (_s * (((325.7925129965739 : go.GoFloat64) + (_s * (((1536.729586084437 : go.GoFloat64) + (_s * (((3199.8582195085955 : go.GoFloat64) + (_s * (((2553.0504064331644 : go.GoFloat64) + (_s * (((474.52854120695537 : go.GoFloat64) + (_s * (-22.44095244658582 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
            };
            var _z = (go._internal.math.Math_float64frombits.float64frombits((go._internal.math.Math_float64bits.float64bits(_x) & (-4294967296i64 : go.GoUInt64) : go.GoUInt64)) : go.GoFloat64);
            var _r = (go._internal.math.Math_exp.exp(((-_z * _z : go.GoFloat64) - (0.5625 : go.GoFloat64) : go.GoFloat64)) * go._internal.math.Math_exp.exp(((((_z - _x : go.GoFloat64)) * ((_z + _x : go.GoFloat64)) : go.GoFloat64) + (r / s : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L342"
            if (_sign) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L343"
                return ((2 : go.GoFloat64) - (_r / _x : go.GoFloat64) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L345"
            return (_r / _x : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L347"
        if (_sign) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L348"
            return (2 : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erf.go#L350"
        return (0 : go.GoFloat64);
    }
