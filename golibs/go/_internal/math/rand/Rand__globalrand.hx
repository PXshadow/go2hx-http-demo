package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function _globalRand():go.Ref<go._internal.math.rand.Rand_rand.Rand> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L319"
        {
            var _r = (go._internal.math.rand.Rand__globalrandgenerator._globalRandGenerator.load() : go.Ref<go._internal.math.rand.Rand_rand.Rand>);
            if (({
                final value = _r;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L320"
                return _r;
            };
        };
        var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = (null : go.Ref<go._internal.math.rand.Rand_rand.Rand>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L325"
        if (go._internal.math.rand.Rand__randautoseed._randautoseed.value() == (("0" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L326"
            go._internal.math.rand.Rand__randautoseed._randautoseed.incNonDefault();
            _r = go._internal.math.rand.Rand_new_.new_(go.Go.asInterface((go.Go.setRef(({} : go._internal.math.rand.Rand_t_lockedsource.T_lockedSource), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_lockedsourcedott_lockedsource.__type__godot_internaldotmathdotranddotRand_t_lockedsourcedotT_lockedSource })) : go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_lockedsourcedott_lockedsource.__type__godot_internaldotmathdotranddotRand_t_lockedsourcedotT_lockedSource })));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L328"
            _r.seed((1i64 : go.GoInt64));
        } else {
            _r = (go.Go.setRef(({ _src : go.Go.asInterface((go.Go.setRef((new go._internal.math.rand.Rand_t_fastsource.T_fastSource() : go._internal.math.rand.Rand_t_fastsource.T_fastSource), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_fastsourcedott_fastsource.__type__godot_internaldotmathdotranddotRand_t_fastsourcedotT_fastSource })) : go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_fastsourcedott_fastsource.__type__godot_internaldotmathdotranddotRand_t_fastsourcedotT_fastSource })), _s64 : go.Go.asInterface((go.Go.setRef((new go._internal.math.rand.Rand_t_fastsource.T_fastSource() : go._internal.math.rand.Rand_t_fastsource.T_fastSource), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_fastsourcedott_fastsource.__type__godot_internaldotmathdotranddotRand_t_fastsourcedotT_fastSource })) : go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_fastsourcedott_fastsource.__type__godot_internaldotmathdotranddotRand_t_fastsourcedotT_fastSource })) } : go._internal.math.rand.Rand_rand.Rand), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_randdotrand.__type__godot_internaldotmathdotranddotRand_randdotRand })) : go.Ref<go._internal.math.rand.Rand_rand.Rand>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L336"
        if (!(go._internal.math.rand.Rand__globalrandgenerator._globalRandGenerator.compareAndSwap(null, go.Go.pointer(_r)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L343"
            return (go._internal.math.rand.Rand__globalrandgenerator._globalRandGenerator.load() : go.Ref<go._internal.math.rand.Rand_rand.Rand>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L346"
        return _r;
    }
