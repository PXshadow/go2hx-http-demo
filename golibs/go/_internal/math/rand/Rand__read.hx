package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function _read(_p:go.Slice<go.GoUInt8>, _src:go._internal.math.rand.Rand_source.Source, _readVal:go.Pointer<go.GoInt64>, _readPos:go.Pointer<go.GoInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _pos = (_readPos.value : go.GoInt8);
        var _val = (_readVal.value : go.GoInt64);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _src;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_sourcedotsource.__type__godot_internaldotmathdotranddotRand_sourcedotSource)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_rngsourcedott_rngsource.__type__godot_internaldotmathdotranddotRand_t_rngsourcedotT_rngSource })) : go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource>), _1 : false };
        }, _rng = __tmp__._0, __0 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L286"
        {
            _n = (0 : go.GoInt);
            while ((_n < (_p.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L287"
                if (_pos == ((0 : go.GoInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L288"
                    if (({
                        final value = _rng;
                        (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                    })) {
                        _val = _rng.int63();
                    } else {
                        _val = _src.int63();
                    };
                    _pos = (7 : go.GoInt8);
                };
_p[(_n : go.GoInt)] = (_val : go.GoUInt8);
_val = (_val >> ((8i64 : go.GoUInt64)) : go.GoInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L297"
                _pos--;
                _n++;
            };
        };
        _readPos.value = _pos;
        _readVal.value = _val;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L301"
        return { _0 : _n, _1 : _err };
    }
