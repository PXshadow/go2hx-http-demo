package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function new_(_src:go._internal.math.rand.Rand_source.Source):go.Ref<go._internal.math.rand.Rand_rand.Rand> {
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _src;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_sourcedotsource.__type__godot_internaldotmathdotranddotRand_sourcedotSource)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_source64dotsource64.__type__godot_internaldotmathdotranddotRand_source64dotSource64) : go._internal.math.rand.Rand_source64.Source64), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.math.rand.Rand_source64.Source64), _1 : false };
        }, _s64 = __tmp__._0, __0 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L80"
        return (go.Go.setRef(({ _src : _src, _s64 : _s64 } : go._internal.math.rand.Rand_rand.Rand), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_randdotrand.__type__godot_internaldotmathdotranddotRand_randdotRand })) : go.Ref<go._internal.math.rand.Rand_rand.Rand>);
    }
