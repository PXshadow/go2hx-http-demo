package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:keep @:allow(go._internal.math.rand.Rand.Rand_asInterface) class Rand_static_extension {
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L273"
        {
            final __type__ = (@:checkr _r ?? throw "null pointer dereference")._src;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_sourcedotsource.__type__godot_internaldotmathdotranddotRand_sourcedotSource)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_lockedsourcedott_lockedsource.__type__godot_internaldotmathdotranddotRand_t_lockedsourcedotT_lockedSource }))) {
                var _src:go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource> = __type__ == null ? (null : go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L275"
                return _src._read(_p, go.Go.pointer((@:checkr _r ?? throw "null pointer dereference")._readVal), go.Go.pointer((@:checkr _r ?? throw "null pointer dereference")._readPos));
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_sourcedotsource.__type__godot_internaldotmathdotranddotRand_sourcedotSource)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_fastsourcedott_fastsource.__type__godot_internaldotmathdotranddotRand_t_fastsourcedotT_fastSource }))) {
                var _src:go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource> = __type__ == null ? (null : go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.math.rand.Rand_t_fastsource.T_fastSource>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L277"
                return _src._read(_p, go.Go.pointer((@:checkr _r ?? throw "null pointer dereference")._readVal), go.Go.pointer((@:checkr _r ?? throw "null pointer dereference")._readPos));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L279"
        return go._internal.math.rand.Rand__read._read(_p, (@:checkr _r ?? throw "null pointer dereference")._src, go.Go.pointer((@:checkr _r ?? throw "null pointer dereference")._readVal), go.Go.pointer((@:checkr _r ?? throw "null pointer dereference")._readPos));
    }
    @:keep
    @:tdfield
    static public function shuffle( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _n:go.GoInt, _swap:(go.GoInt, go.GoInt) -> Void):Void {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L248"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L249"
            throw new go.AnyInterface(("invalid argument to Shuffle" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _i = (_n - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L259"
        while ((_i > (2147483646 : go.GoInt) : Bool)) {
            var _j = (_r.int63n(((_i + (1 : go.GoInt) : go.GoInt) : go.GoInt64)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L261"
            _swap(_i, _j);
            _i--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L263"
        while ((_i > (0 : go.GoInt) : Bool)) {
            var _j = (_r._int31n(((_i + (1 : go.GoInt) : go.GoInt) : go.GoInt32)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L265"
            _swap(_i, _j);
            _i--;
        };
    }
    @:keep
    @:tdfield
    static public function perm( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _n:go.GoInt):go.Slice<go.GoInt> {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        var _m = (new go.Slice<go.GoInt>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L236"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _j = (_r.intn((_i + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
_m[(_i : go.GoInt)] = _m[(_j : go.GoInt)];
_m[(_j : go.GoInt)] = _i;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L241"
        return _m;
    }
    @:keep
    @:tdfield
    static public function float32( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoFloat32 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        var _f_42:go.GoFloat32 = (0 : go.GoFloat32);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 2965863i64;
                } else if (__value__ == (2965863i64)) {
                    _f_42 = (_r.float64() : go.GoFloat32);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L221"
                    if (_f_42 == ((1 : go.GoFloat64))) {
                        _gotoNext = 2965908i64;
                    } else {
                        _gotoNext = 2965976i64;
                    };
                } else if (__value__ == (2965908i64)) {
                    _gotoNext = 2965863i64;
                } else if (__value__ == (2965976i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L224"
                    return _f_42;
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function float64( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoFloat64 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        var _f_41:go.GoFloat64 = (0 : go.GoFloat64);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 2965395i64;
                } else if (__value__ == (2965395i64)) {
                    _f_41 = ((_r.int63() : go.GoFloat64) / (9.223372036854776e+18 : go.GoFloat64) : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L208"
                    if (_f_41 == ((1 : go.GoFloat64))) {
                        _gotoNext = 2965450i64;
                    } else {
                        _gotoNext = 2965512i64;
                    };
                } else if (__value__ == (2965450i64)) {
                    _gotoNext = 2965395i64;
                } else if (__value__ == (2965512i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L211"
                    return _f_41;
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function intn( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _n:go.GoInt):go.GoInt {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L179"
        if ((_n <= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L180"
            throw new go.AnyInterface(("invalid argument to Intn" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L182"
        if ((_n <= (2147483647 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L183"
            return (_r.int31n((_n : go.GoInt32)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L185"
        return (_r.int63n((_n : go.GoInt64)) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _int31n( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _n:go.GoInt32):go.GoInt32 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        var _v = (_r.uint32() : go.GoUInt32);
        var _prod = ((_v : go.GoUInt64) * (_n : go.GoUInt64) : go.GoUInt64);
        var _low = (_prod : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L165"
        if ((_low < (_n : go.GoUInt32) : Bool)) {
            var _thresh = ((-_n : go.GoUInt32) % (_n : go.GoUInt32) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L167"
            while ((_low < _thresh : Bool)) {
                _v = _r.uint32();
                _prod = ((_v : go.GoUInt64) * (_n : go.GoUInt64) : go.GoUInt64);
                _low = (_prod : go.GoUInt32);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L173"
        return ((_prod >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function int31n( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _n:go.GoInt32):go.GoInt32 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L138"
        if ((_n <= (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L139"
            throw new go.AnyInterface(("invalid argument to Int31n" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L141"
        if ((_n & ((_n - (1 : go.GoInt32) : go.GoInt32)) : go.GoInt32) == ((0 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L142"
            return (_r.int31() & ((_n - (1 : go.GoInt32) : go.GoInt32)) : go.GoInt32);
        };
        var _max = (((2147483647u32 : go.GoUInt32) - ((-2147483648u32 : go.GoUInt32) % (_n : go.GoUInt32) : go.GoUInt32) : go.GoUInt32) : go.GoInt32);
        var _v = (_r.int31() : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L146"
        while ((_v > _max : Bool)) {
            _v = _r.int31();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L149"
        return (_v % _n : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function int63n( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _n:go.GoInt64):go.GoInt64 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L121"
        if ((_n <= (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L122"
            throw new go.AnyInterface(("invalid argument to Int63n" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L124"
        if ((_n & ((_n - (1i64 : go.GoInt64) : go.GoInt64)) : go.GoInt64) == ((0i64 : go.GoInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L125"
            return (_r.int63() & ((_n - (1i64 : go.GoInt64) : go.GoInt64)) : go.GoInt64);
        };
        var _max = (((9223372036854775807i64 : go.GoUInt64) - ((-9223372036854775808i64 : go.GoUInt64) % (_n : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoInt64);
        var _v = (_r.int63() : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L129"
        while ((_v > _max : Bool)) {
            _v = _r.int63();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L132"
        return (_v % _n : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function int_( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoInt {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        var _u = (_r.int63() : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L115"
        return (((_u << (1i64 : go.GoUInt64) : go.GoUInt) >> (1i64 : go.GoUInt64) : go.GoUInt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function int31( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoInt32 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L110"
        return ((_r.int63() >> (32i64 : go.GoUInt64) : go.GoInt64) : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function uint64( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoUInt64 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L103"
        if ((@:checkr _r ?? throw "null pointer dereference")._s64 != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L104"
            return (@:checkr _r ?? throw "null pointer dereference")._s64.uint64();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L106"
        return (((_r.int63() : go.GoUInt64) >> (31i64 : go.GoUInt64) : go.GoUInt64) | ((_r.int63() : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function uint32( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoUInt32 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L99"
        return ((_r.int63() >> (31i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function int63( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoInt64 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L96"
        return (@:checkr _r ?? throw "null pointer dereference")._src.int63();
    }
    @:keep
    @:tdfield
    static public function seed( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _seed:go.GoInt64):Void {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L86"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _r ?? throw "null pointer dereference")._src;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_sourcedotsource.__type__godot_internaldotmathdotranddotRand_sourcedotSource)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_lockedsourcedott_lockedsource.__type__godot_internaldotmathdotranddotRand_t_lockedsourcedotT_lockedSource })) : go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.math.rand.Rand_t_lockedsource.T_lockedSource>), _1 : false };
            }, _lk = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L87"
                _lk._seedPos(_seed, go.Go.pointer((@:checkr _r ?? throw "null pointer dereference")._readPos));
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L88"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L91"
        (@:checkr _r ?? throw "null pointer dereference")._src.seed(_seed);
        (@:checkr _r ?? throw "null pointer dereference")._readPos = (0 : go.GoInt8);
    }
    @:keep
    @:tdfield
    static public function normFloat64( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoFloat64 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L38"
        while (true) {
            var _j = (_r.uint32() : go.GoInt32);
            var _i = (_j & (127 : go.GoInt32) : go.GoInt32);
            var _x = ((_j : go.GoFloat64) * (go._internal.math.rand.Rand__wn._wn[(_i : go.GoInt)] : go.GoFloat64) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L42"
            if ((go._internal.math.rand.Rand__absint32._absInt32(_j) < go._internal.math.rand.Rand__kn._kn[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L44"
                return _x;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L47"
            if (_i == ((0 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L49"
                while (true) {
                    _x = (-go._internal.math.Math_log.log(_r.float64()) * (0.29047645161474317 : go.GoFloat64) : go.GoFloat64);
                    var _y = (-go._internal.math.Math_log.log(_r.float64()) : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L52"
                    if (((_y + _y : go.GoFloat64) >= (_x * _x : go.GoFloat64) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L53"
                        break;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L56"
                if ((_j > (0 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L57"
                    return ((3.442619855899 : go.GoFloat64) + _x : go.GoFloat64);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L59"
                return ((-3.442619855899 : go.GoFloat64) - _x : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L61"
            if (((go._internal.math.rand.Rand__fn._fn[(_i : go.GoInt)] + ((_r.float64() : go.GoFloat32) * ((go._internal.math.rand.Rand__fn._fn[((_i - (1 : go.GoInt32) : go.GoInt32) : go.GoInt)] - go._internal.math.rand.Rand__fn._fn[(_i : go.GoInt)] : go.GoFloat32)) : go.GoFloat32) : go.GoFloat32) < (go._internal.math.Math_exp.exp((((-0.5 : go.GoFloat64) * _x : go.GoFloat64) * _x : go.GoFloat64)) : go.GoFloat32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L62"
                return _x;
            };
        };
    }
    @:keep
    @:tdfield
    static public function expFloat64( _r:go.Ref<go._internal.math.rand.Rand_rand.Rand>):go.GoFloat64 {
        @:recv var _r:go.Ref<go._internal.math.rand.Rand_rand.Rand> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/exp.go#L31"
        while (true) {
            var _j = (_r.uint32() : go.GoUInt32);
            var _i = (_j & (255u32 : go.GoUInt32) : go.GoUInt32);
            var _x = ((_j : go.GoFloat64) * (go._internal.math.rand.Rand__we._we[(_i : go.GoInt)] : go.GoFloat64) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/exp.go#L35"
            if ((_j < go._internal.math.rand.Rand__ke._ke[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/exp.go#L36"
                return _x;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/exp.go#L38"
            if (_i == ((0u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/exp.go#L39"
                return ((7.69711747013105 : go.GoFloat64) - go._internal.math.Math_log.log(_r.float64()) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/exp.go#L41"
            if (((go._internal.math.rand.Rand__fe._fe[(_i : go.GoInt)] + ((_r.float64() : go.GoFloat32) * ((go._internal.math.rand.Rand__fe._fe[((_i - (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] - go._internal.math.rand.Rand__fe._fe[(_i : go.GoInt)] : go.GoFloat32)) : go.GoFloat32) : go.GoFloat32) < (go._internal.math.Math_exp.exp(-_x) : go.GoFloat32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/exp.go#L42"
                return _x;
            };
        };
    }
}
