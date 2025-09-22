package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:keep @:allow(go._internal.math.rand.Rand.T_rngSource_asInterface) class T_rngSource_static_extension {
    @:keep
    @:tdfield
    static public function uint64( _rng:go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource>):go.GoUInt64 {
        @:recv var _rng:go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource> = _rng;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L239"
        (@:checkr _rng ?? throw "null pointer dereference")._tap--;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L240"
        if (((@:checkr _rng ?? throw "null pointer dereference")._tap < (0 : go.GoInt) : Bool)) {
            (@:checkr _rng ?? throw "null pointer dereference")._tap = ((@:checkr _rng ?? throw "null pointer dereference")._tap + ((607 : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L244"
        (@:checkr _rng ?? throw "null pointer dereference")._feed--;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L245"
        if (((@:checkr _rng ?? throw "null pointer dereference")._feed < (0 : go.GoInt) : Bool)) {
            (@:checkr _rng ?? throw "null pointer dereference")._feed = ((@:checkr _rng ?? throw "null pointer dereference")._feed + ((607 : go.GoInt)) : go.GoInt);
        };
        var _x = ((@:checkr _rng ?? throw "null pointer dereference")._vec[((@:checkr _rng ?? throw "null pointer dereference")._feed : go.GoInt)] + (@:checkr _rng ?? throw "null pointer dereference")._vec[((@:checkr _rng ?? throw "null pointer dereference")._tap : go.GoInt)] : go.GoInt64);
        (@:checkr _rng ?? throw "null pointer dereference")._vec[((@:checkr _rng ?? throw "null pointer dereference")._feed : go.GoInt)] = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L251"
        return (_x : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function int63( _rng:go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource>):go.GoInt64 {
        @:recv var _rng:go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource> = _rng;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L234"
        return ((_rng.uint64() & (9223372036854775807i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function seed( _rng:go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource>, _seed:go.GoInt64):Void {
        @:recv var _rng:go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource> = _rng;
        (@:checkr _rng ?? throw "null pointer dereference")._tap = (0 : go.GoInt);
        (@:checkr _rng ?? throw "null pointer dereference")._feed = (334 : go.GoInt);
        _seed = (_seed % (2147483647i64 : go.GoInt64) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L209"
        if ((_seed < (0i64 : go.GoInt64) : Bool)) {
            _seed = (_seed + ((2147483647i64 : go.GoInt64)) : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L212"
        if (_seed == ((0i64 : go.GoInt64))) {
            _seed = (89482311i64 : go.GoInt64);
        };
        var _x = (_seed : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L217"
        {
            var _i = (-20 : go.GoInt);
            while ((_i < (607 : go.GoInt) : Bool)) {
                _x = go._internal.math.rand.Rand__seedrand._seedrand(_x);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L219"
                if ((_i >= (0 : go.GoInt) : Bool)) {
                    var _u:go.GoInt64 = (0 : go.GoInt64);
                    _u = ((_x : go.GoInt64) << (40i64 : go.GoUInt64) : go.GoInt64);
                    _x = go._internal.math.rand.Rand__seedrand._seedrand(_x);
                    _u = (_u ^ (((_x : go.GoInt64) << (20i64 : go.GoUInt64) : go.GoInt64)) : go.GoInt64);
                    _x = go._internal.math.rand.Rand__seedrand._seedrand(_x);
                    _u = (_u ^ ((_x : go.GoInt64)) : go.GoInt64);
                    _u = (_u ^ (go._internal.math.rand.Rand__rngcooked._rngCooked[(_i : go.GoInt)]) : go.GoInt64);
                    (@:checkr _rng ?? throw "null pointer dereference")._vec[(_i : go.GoInt)] = _u;
                };
                _i++;
            };
        };
    }
}
