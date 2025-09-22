package go._internal.math;
import go._internal.math.bits.Bits;
function _qzero(_x:go.GoFloat64):go.GoFloat64 {
        var _p:go.Ref<go.GoArray<go.GoFloat64>> = new go.GoArray<go.GoFloat64>(6, 6).__setNumber32__().__setNil__(), _q:go.Ref<go.GoArray<go.GoFloat64>> = new go.GoArray<go.GoFloat64>(6, 6).__setNumber32__().__setNil__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L412"
        if ((_x >= (8 : go.GoFloat64) : Bool)) {
            _p = (go.Go.setRef(go._internal.math.Math__q0r8._q0R8, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
            _q = (go.Go.setRef(go._internal.math.Math__q0s8._q0S8, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
        } else if ((_x >= (4.5454 : go.GoFloat64) : Bool)) {
            _p = (go.Go.setRef(go._internal.math.Math__q0r5._q0R5, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
            _q = (go.Go.setRef(go._internal.math.Math__q0s5._q0S5, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
        } else if ((_x >= (2.8571 : go.GoFloat64) : Bool)) {
            _p = (go.Go.setRef(go._internal.math.Math__q0r3._q0R3, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
            _q = (go.Go.setRef(go._internal.math.Math__q0s3._q0S3, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
        } else if ((_x >= (2 : go.GoFloat64) : Bool)) {
            _p = (go.Go.setRef(go._internal.math.Math__q0r2._q0R2, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
            _q = (go.Go.setRef(go._internal.math.Math__q0s2._q0S2, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, 6) })) : go.Ref<go.GoArray<go.GoFloat64>>);
        };
        var _z = ((1 : go.GoFloat64) / ((_x * _x : go.GoFloat64)) : go.GoFloat64);
        var _r = (_p[(0 : go.GoInt)] + (_z * ((_p[(1 : go.GoInt)] + (_z * ((_p[(2 : go.GoInt)] + (_z * ((_p[(3 : go.GoInt)] + (_z * ((_p[(4 : go.GoInt)] + (_z * _p[(5 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        var _s = ((1 : go.GoFloat64) + (_z * ((_q[(0 : go.GoInt)] + (_z * ((_q[(1 : go.GoInt)] + (_z * ((_q[(2 : go.GoInt)] + (_z * ((_q[(3 : go.GoInt)] + (_z * ((_q[(4 : go.GoInt)] + (_z * _q[(5 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L428"
        return ((((-0.125 : go.GoFloat64) + (_r / _s : go.GoFloat64) : go.GoFloat64)) / _x : go.GoFloat64);
    }
