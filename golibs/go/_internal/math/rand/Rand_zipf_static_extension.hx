package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:keep @:allow(go._internal.math.rand.Rand.Zipf_asInterface) class Zipf_static_extension {
    @:keep
    @:tdfield
    static public function uint64( _z:go.Ref<go._internal.math.rand.Rand_zipf.Zipf>):go.GoUInt64 {
        @:recv var _z:go.Ref<go._internal.math.rand.Rand_zipf.Zipf> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L59"
        if (({
            final value = _z;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L60"
            throw new go.AnyInterface(("rand: nil Zipf" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _k = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L64"
        while (true) {
            var _r = ((@:checkr _z ?? throw "null pointer dereference")._r.float64() : go.GoFloat64);
            var _ur = ((@:checkr _z ?? throw "null pointer dereference")._hxm + (_r * (@:checkr _z ?? throw "null pointer dereference")._hx0minusHxm : go.GoFloat64) : go.GoFloat64);
            var _x = (_z._hinv(_ur) : go.GoFloat64);
            _k = go._internal.math.Math_floor.floor((_x + (0.5 : go.GoFloat64) : go.GoFloat64));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L69"
            if (((_k - _x : go.GoFloat64) <= (@:checkr _z ?? throw "null pointer dereference")._s : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L70"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L72"
            if ((_ur >= (_z._h((_k + (0.5 : go.GoFloat64) : go.GoFloat64)) - go._internal.math.Math_exp.exp((-go._internal.math.Math_log.log((_k + (@:checkr _z ?? throw "null pointer dereference")._v : go.GoFloat64)) * (@:checkr _z ?? throw "null pointer dereference")._q : go.GoFloat64)) : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L73"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L76"
        return (_k : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function _hinv( _z:go.Ref<go._internal.math.rand.Rand_zipf.Zipf>, _x:go.GoFloat64):go.GoFloat64 {
        @:recv var _z:go.Ref<go._internal.math.rand.Rand_zipf.Zipf> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L32"
        return (go._internal.math.Math_exp.exp(((@:checkr _z ?? throw "null pointer dereference")._oneminusQinv * go._internal.math.Math_log.log(((@:checkr _z ?? throw "null pointer dereference")._oneminusQ * _x : go.GoFloat64)) : go.GoFloat64)) - (@:checkr _z ?? throw "null pointer dereference")._v : go.GoFloat64);
    }
    @:keep
    @:tdfield
    static public function _h( _z:go.Ref<go._internal.math.rand.Rand_zipf.Zipf>, _x:go.GoFloat64):go.GoFloat64 {
        @:recv var _z:go.Ref<go._internal.math.rand.Rand_zipf.Zipf> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L28"
        return (go._internal.math.Math_exp.exp(((@:checkr _z ?? throw "null pointer dereference")._oneminusQ * go._internal.math.Math_log.log(((@:checkr _z ?? throw "null pointer dereference")._v + _x : go.GoFloat64)) : go.GoFloat64)) * (@:checkr _z ?? throw "null pointer dereference")._oneminusQinv : go.GoFloat64);
    }
}
