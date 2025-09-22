package go._internal.math;
import go._internal.math.bits.Bits;
function _pzero(_x:go.GoFloat64):go.GoFloat64 {
        var _p:go.Ref<go.GoArray<go.GoFloat64>> = new go.GoArray<go.GoFloat64>(6, 6).__setNumber32__().__setNil__();
        var _q:go.Ref<go.GoArray<go.GoFloat64>> = new go.GoArray<go.GoFloat64>(5, 5).__setNumber32__().__setNil__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L310"
        if ((_x >= (8 : go.GoFloat64) : Bool)) {
            _p = (go.Go.setRef(go._internal.math.Math__p0r8._p0R8, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
            _q = (go.Go.setRef(go._internal.math.Math__p0s8._p0S8, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 5) })) : go.Ref<go.GoArray<go.GoFloat64>>);
        } else if ((_x >= (4.5454 : go.GoFloat64) : Bool)) {
            _p = (go.Go.setRef(go._internal.math.Math__p0r5._p0R5, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
            _q = (go.Go.setRef(go._internal.math.Math__p0s5._p0S5, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 5) })) : go.Ref<go.GoArray<go.GoFloat64>>);
        } else if ((_x >= (2.8571 : go.GoFloat64) : Bool)) {
            _p = (go.Go.setRef(go._internal.math.Math__p0r3._p0R3, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
            _q = (go.Go.setRef(go._internal.math.Math__p0s3._p0S3, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 5) })) : go.Ref<go.GoArray<go.GoFloat64>>);
        } else if ((_x >= (2 : go.GoFloat64) : Bool)) {
            _p = (go.Go.setRef(go._internal.math.Math__p0r2._p0R2, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
            _q = (go.Go.setRef(go._internal.math.Math__p0s2._p0S2, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 5) })) : go.Ref<go.GoArray<go.GoFloat64>>);
        };
        var _z = ((1 : go.GoFloat64) / ((_x * _x : go.GoFloat64)) : go.GoFloat64);
        var _r = (_p[(0 : go.GoInt)] + (_z * ((_p[(1 : go.GoInt)] + (_z * ((_p[(2 : go.GoInt)] + (_z * ((_p[(3 : go.GoInt)] + (_z * ((_p[(4 : go.GoInt)] + (_z * _p[(5 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        var _s = ((1 : go.GoFloat64) + (_z * ((_q[(0 : go.GoInt)] + (_z * ((_q[(1 : go.GoInt)] + (_z * ((_q[(2 : go.GoInt)] + (_z * ((_q[(3 : go.GoInt)] + (_z * _q[(4 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L326"
        return ((1 : go.GoFloat64) + (_r / _s : go.GoFloat64) : go.GoFloat64);
    }
