package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function _newSource(_seed:go.GoInt64):go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource> {
        var _rng:go._internal.math.rand.Rand_t_rngsource.T_rngSource = ({} : go._internal.math.rand.Rand_t_rngsource.T_rngSource);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L57"
        _rng.seed(_seed);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L58"
        return (go.Go.setRef(_rng, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_rngsourcedott_rngsource.__type__godot_internaldotmathdotranddotRand_t_rngsourcedotT_rngSource })) : go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource>);
    }
