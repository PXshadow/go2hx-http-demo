package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:keep @:allow(go._internal.math.rand.Rand.T_fastSource_asInterface) class T_fastSource_static_extension {
    @:keep
    @:tdfield
    static public function _read( _fs:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>, _p:go.Slice<go.GoUInt8>, _readVal:go.Pointer<go.GoInt64>, _readPos:go.Pointer<go.GoInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fs:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource> = _fs;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L372"
        (@:checkr _fs ?? throw "null pointer dereference")._mu.lock();
        {
            var __tmp__ = go._internal.math.rand.Rand__read._read(_p, go.Go.asInterface(_fs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_fastsourcedott_fastsource.__type__godot_internaldotmathdotranddotRand_t_fastsourcedotT_fastSource })), _readVal, _readPos);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L374"
        (@:checkr _fs ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L375"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function uint64( _:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>):go.GoUInt64 {
        @:recv var _:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L368"
        return go._internal.math.rand.Rand__fastrand64._fastrand64();
    }
    @:keep
    @:tdfield
    static public function seed( _:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>, _0:go.GoInt64):Void {
        @:recv var _:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L364"
        throw new go.AnyInterface(("internal error: call to fastSource.Seed" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function int63( _:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>):go.GoInt64 {
        @:recv var _:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L360"
        return ((go._internal.math.rand.Rand__fastrand64._fastrand64() & (9223372036854775807i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt64);
    }
}
