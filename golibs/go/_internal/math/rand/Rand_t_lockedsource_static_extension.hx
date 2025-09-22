package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:keep @:allow(go._internal.math.rand.Rand.T_lockedSource_asInterface) class T_lockedSource_static_extension {
    @:keep
    @:tdfield
    static public function _read( _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>, _p:go.Slice<go.GoUInt8>, _readVal:go.Pointer<go.GoInt64>, _readPos:go.Pointer<go.GoInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L543"
        (@:checkr _r ?? throw "null pointer dereference")._lk.lock();
        {
            var __tmp__ = go._internal.math.rand.Rand__read._read(_p, go.Go.asInterface((@:checkr _r ?? throw "null pointer dereference")._s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_rngsourcedott_rngsource.__type__godot_internaldotmathdotranddotRand_t_rngsourcedotT_rngSource })), _readVal, _readPos);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L545"
        (@:checkr _r ?? throw "null pointer dereference")._lk.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L546"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _seed( _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>, _seed:go.GoInt64):Void {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L534"
        if (({
            final value = (@:checkr _r ?? throw "null pointer dereference")._s;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _r ?? throw "null pointer dereference")._s = go._internal.math.rand.Rand__newsource._newSource(_seed);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L537"
            (@:checkr _r ?? throw "null pointer dereference")._s.seed(_seed);
        };
    }
    @:keep
    @:tdfield
    static public function _seedPos( _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>, _seed:go.GoInt64, _readPos:go.Pointer<go.GoInt8>):Void {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L525"
        (@:checkr _r ?? throw "null pointer dereference")._lk.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L526"
        _r._seed(_seed);
        _readPos.value = (0 : go.GoInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L528"
        (@:checkr _r ?? throw "null pointer dereference")._lk.unlock();
    }
    @:keep
    @:tdfield
    static public function seed( _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>, _seed:go.GoInt64):Void {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L518"
        (@:checkr _r ?? throw "null pointer dereference")._lk.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L519"
        _r._seed(_seed);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L520"
        (@:checkr _r ?? throw "null pointer dereference")._lk.unlock();
    }
    @:keep
    @:tdfield
    static public function uint64( _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>):go.GoUInt64 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource> = _r;
        var _n = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L511"
        (@:checkr _r ?? throw "null pointer dereference")._lk.lock();
        _n = (@:checkr _r ?? throw "null pointer dereference")._s.uint64();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L513"
        (@:checkr _r ?? throw "null pointer dereference")._lk.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L514"
        return _n;
    }
    @:keep
    @:tdfield
    static public function int63( _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>):go.GoInt64 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource> = _r;
        var _n = (0 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L504"
        (@:checkr _r ?? throw "null pointer dereference")._lk.lock();
        _n = (@:checkr _r ?? throw "null pointer dereference")._s.int63();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L506"
        (@:checkr _r ?? throw "null pointer dereference")._lk.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L507"
        return _n;
    }
}
