package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function newZipf(_r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _s:go.GoFloat64, _v:go.GoFloat64, _imax:go.GoUInt64):go.Ref<go._internal.math.rand.Rand_zipf.Zipf> {
        var _z = (go.Go.setRef(({} : go._internal.math.rand.Rand_zipf.Zipf), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_zipfdotzipf.__type__godot_internaldotmathdotranddotRand_zipfdotZipf })) : go.Ref<go._internal.math.rand.Rand_zipf.Zipf>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L41"
        if (((_s <= (1 : go.GoFloat64) : Bool) || (_v < (1 : go.GoFloat64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L42"
            return null;
        };
        (@:checkr _z ?? throw "null pointer dereference")._r = _r;
        (@:checkr _z ?? throw "null pointer dereference")._imax = (_imax : go.GoFloat64);
        (@:checkr _z ?? throw "null pointer dereference")._v = _v;
        (@:checkr _z ?? throw "null pointer dereference")._q = _s;
        (@:checkr _z ?? throw "null pointer dereference")._oneminusQ = ((1 : go.GoFloat64) - (@:checkr _z ?? throw "null pointer dereference")._q : go.GoFloat64);
        (@:checkr _z ?? throw "null pointer dereference")._oneminusQinv = ((1 : go.GoFloat64) / (@:checkr _z ?? throw "null pointer dereference")._oneminusQ : go.GoFloat64);
        (@:checkr _z ?? throw "null pointer dereference")._hxm = _z._h(((@:checkr _z ?? throw "null pointer dereference")._imax + (0.5 : go.GoFloat64) : go.GoFloat64));
        (@:checkr _z ?? throw "null pointer dereference")._hx0minusHxm = ((_z._h((0.5 : go.GoFloat64)) - go._internal.math.Math_exp.exp((go._internal.math.Math_log.log((@:checkr _z ?? throw "null pointer dereference")._v) * (-(@:checkr _z ?? throw "null pointer dereference")._q) : go.GoFloat64)) : go.GoFloat64) - (@:checkr _z ?? throw "null pointer dereference")._hxm : go.GoFloat64);
        (@:checkr _z ?? throw "null pointer dereference")._s = ((1 : go.GoFloat64) - _z._hinv((_z._h((1.5 : go.GoFloat64)) - go._internal.math.Math_exp.exp((-(@:checkr _z ?? throw "null pointer dereference")._q * go._internal.math.Math_log.log(((@:checkr _z ?? throw "null pointer dereference")._v + (1 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/zipf.go#L53"
        return _z;
    }
