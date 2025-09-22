package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:structInit @:using(go._internal.math.rand.Rand_zipf_static_extension.Zipf_static_extension) @:using(go._internal.math.rand.Rand_zipf_static_extension.Zipf_static_extension) class Zipf {
    public var _r : go.Ref<go._internal.math.rand.Rand_rand.Rand> = (null : go.Ref<go._internal.math.rand.Rand_rand.Rand>);
    public var _imax : go.GoFloat64 = 0;
    public var _v : go.GoFloat64 = 0;
    public var _q : go.GoFloat64 = 0;
    public var _s : go.GoFloat64 = 0;
    public var _oneminusQ : go.GoFloat64 = 0;
    public var _oneminusQinv : go.GoFloat64 = 0;
    public var _hxm : go.GoFloat64 = 0;
    public var _hx0minusHxm : go.GoFloat64 = 0;
    public function new(?_r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, ?_imax:go.GoFloat64, ?_v:go.GoFloat64, ?_q:go.GoFloat64, ?_s:go.GoFloat64, ?_oneminusQ:go.GoFloat64, ?_oneminusQinv:go.GoFloat64, ?_hxm:go.GoFloat64, ?_hx0minusHxm:go.GoFloat64) {
        if (_r != null) this._r = _r;
        if (_imax != null) this._imax = _imax;
        if (_v != null) this._v = _v;
        if (_q != null) this._q = _q;
        if (_s != null) this._s = _s;
        if (_oneminusQ != null) this._oneminusQ = _oneminusQ;
        if (_oneminusQinv != null) this._oneminusQinv = _oneminusQinv;
        if (_hxm != null) this._hxm = _hxm;
        if (_hx0minusHxm != null) this._hx0minusHxm = _hx0minusHxm;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_r", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_randdotrand.__type__godot_internaldotmathdotranddotRand_randdotRand }) }, optional : false }, { name : "_imax", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false }, { name : "_v", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false }, { name : "_q", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false }, { name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false }, { name : "_oneminusQ", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false }, { name : "_oneminusQinv", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false }, { name : "_hxm", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false }, { name : "_hx0minusHxm", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false }])));
    public function __copy__() {
        return new Zipf(_r, _imax, _v, _q, _s, _oneminusQ, _oneminusQinv, _hxm, _hx0minusHxm);
    }
}
