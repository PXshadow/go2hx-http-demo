package go._internal.math.bits;
function div64(_hi:go.GoUInt64, _lo:go.GoUInt64, _y:go.GoUInt64):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } {
        var _quo = (0 : go.GoUInt64), _rem = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L519"
        if (_y == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L520"
            throw ({
                final __t__ = go._internal.math.bits.Bits__divideerror._divideError;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L522"
        if ((_y <= _hi : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L523"
            throw ({
                final __t__ = go._internal.math.bits.Bits__overflowerror._overflowError;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L527"
        if (_hi == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L528"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } = { _0 : (_lo / _y : go.GoUInt64), _1 : (_lo % _y : go.GoUInt64) };
                _quo = __tmp__._0;
                _rem = __tmp__._1;
                __tmp__;
            };
        };
        var _s = (go._internal.math.bits.Bits_leadingzeros64.leadingZeros64(_y) : go.GoUInt);
        _y = (_y << (_s) : go.GoUInt64);
        {};
        var _yn1 = (_y >> (32i64 : go.GoUInt64) : go.GoUInt64);
        var _yn0 = (_y & (4294967295i64 : go.GoUInt64) : go.GoUInt64);
        var _un32 = ((_hi << _s : go.GoUInt64) | (_lo >> (((64u32 : go.GoUInt) - _s : go.GoUInt)) : go.GoUInt64) : go.GoUInt64);
        var _un10 = (_lo << _s : go.GoUInt64);
        var _un1 = (_un10 >> (32i64 : go.GoUInt64) : go.GoUInt64);
        var _un0 = (_un10 & (4294967295i64 : go.GoUInt64) : go.GoUInt64);
        var _q1 = (_un32 / _yn1 : go.GoUInt64);
        var _rhat = (_un32 - (_q1 * _yn1 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L547"
        while (((_q1 >= (4294967296i64 : go.GoUInt64) : Bool) || ((_q1 * _yn0 : go.GoUInt64) > (((4294967296i64 : go.GoUInt64) * _rhat : go.GoUInt64) + _un1 : go.GoUInt64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L548"
            _q1--;
            _rhat = (_rhat + (_yn1) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L550"
            if ((_rhat >= (4294967296i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L551"
                break;
            };
        };
        var _un21 = (((_un32 * (4294967296i64 : go.GoUInt64) : go.GoUInt64) + _un1 : go.GoUInt64) - (_q1 * _y : go.GoUInt64) : go.GoUInt64);
        var _q0 = (_un21 / _yn1 : go.GoUInt64);
        _rhat = (_un21 - (_q0 * _yn1 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L559"
        while (((_q0 >= (4294967296i64 : go.GoUInt64) : Bool) || ((_q0 * _yn0 : go.GoUInt64) > (((4294967296i64 : go.GoUInt64) * _rhat : go.GoUInt64) + _un0 : go.GoUInt64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L560"
            _q0--;
            _rhat = (_rhat + (_yn1) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L562"
            if ((_rhat >= (4294967296i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L563"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L567"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } = { _0 : ((_q1 * (4294967296i64 : go.GoUInt64) : go.GoUInt64) + _q0 : go.GoUInt64), _1 : (((((_un21 * (4294967296i64 : go.GoUInt64) : go.GoUInt64) + _un0 : go.GoUInt64) - (_q0 * _y : go.GoUInt64) : go.GoUInt64)) >> _s : go.GoUInt64) };
            _quo = __tmp__._0;
            _rem = __tmp__._1;
            __tmp__;
        };
    }
