package go._internal.math;
import go._internal.math.bits.Bits;
function erfinv(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L79"
        if (((go._internal.math.Math_isnan.isNaN(_x) || (_x <= (-1 : go.GoFloat64) : Bool) : Bool) || (_x >= (1 : go.GoFloat64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L80"
            if (((_x == (-1 : go.GoFloat64)) || (_x == (1 : go.GoFloat64)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L81"
                return go._internal.math.Math_inf.inf((_x : go.GoInt));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L83"
            return go._internal.math.Math_nan.naN();
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L87"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        var _ans:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L93"
        if ((_x <= (0.85 : go.GoFloat64) : Bool)) {
            var _r = ((0.180625 : go.GoFloat64) - (((0.25 : go.GoFloat64) * _x : go.GoFloat64) * _x : go.GoFloat64) : go.GoFloat64);
            var _z1 = (((((((((((((((((((((887.0940696254552 : go.GoFloat64) * _r : go.GoFloat64) + (11819.493347062295 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (23782.041382114385 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (16235.862515167575 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (4854.886889384388 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (697.062665343896 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (47.07268811238398 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (1.1975323115670913 : go.GoFloat64) : go.GoFloat64);
            var _z2 = (((((((((((((((((((((5226.495278852854 : go.GoFloat64) * _r : go.GoFloat64) + (28729.085735721943 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (39307.89580009271 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (21213.794301586597 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (5394.196021424751 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (687.1870074920579 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (42.31333070160091 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (1 : go.GoFloat64) : go.GoFloat64);
            _ans = (((_x * _z1 : go.GoFloat64)) / _z2 : go.GoFloat64);
        } else {
            var _z1:go.GoFloat64 = (0 : go.GoFloat64), _z2:go.GoFloat64 = (0 : go.GoFloat64);
            var _r = (go._internal.math.Math_sqrt.sqrt(((0.6931471805599453 : go.GoFloat64) - go._internal.math.Math_log.log(((1 : go.GoFloat64) - _x : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L101"
            if ((_r <= (5 : go.GoFloat64) : Bool)) {
                _r = (_r - ((1.6 : go.GoFloat64)) : go.GoFloat64);
                _z1 = (((((((((((((((((((((0.0007745450142783414 : go.GoFloat64) * _r : go.GoFloat64) + (0.022723844989269184 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.2417807251774506 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (1.2704582524523684 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (3.6478483247632045 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (5.769497221460691 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (4.630337846156546 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (1.4234371107496835 : go.GoFloat64) : go.GoFloat64);
                _z2 = (((((((((((((((((((((1.4859850019840355e-09 : go.GoFloat64) * _r : go.GoFloat64) + (0.0007744145906515771 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.021494160384252878 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.2094506521051275 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.9754783200178743 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (2.3707661626024534 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (2.9036514445419948 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (1.4142135623730951 : go.GoFloat64) : go.GoFloat64);
            } else {
                _r = (_r - ((5 : go.GoFloat64)) : go.GoFloat64);
                _z1 = (((((((((((((((((((((2.0103343992922881e-07 : go.GoFloat64) * _r : go.GoFloat64) + (2.7115555687434876e-05 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.0012426609473880784 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.026532189526576124 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.29656057182850487 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (1.7848265399172913 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (5.463784911164114 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (6.657904643501103 : go.GoFloat64) : go.GoFloat64);
                _z2 = (((((((((((((((((((((2.8910246058729655e-15 : go.GoFloat64) * _r : go.GoFloat64) + (2.010321207683943e-07 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (2.6110884050805935e-05 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.0011128009970788597 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.02103693768272069 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.19364809469506591 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (0.8482908416595164 : go.GoFloat64) : go.GoFloat64)) * _r : go.GoFloat64) + (1.4142135623730951 : go.GoFloat64) : go.GoFloat64);
            };
            _ans = (_z1 / _z2 : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L113"
        if (_sign) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L114"
            return -_ans;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L116"
        return _ans;
    }
