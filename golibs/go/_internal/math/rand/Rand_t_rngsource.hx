package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:structInit @:using(go._internal.math.rand.Rand_t_rngsource_static_extension.T_rngSource_static_extension) @:using(go._internal.math.rand.Rand_t_rngsource_static_extension.T_rngSource_static_extension) class T_rngSource {
    public var _tap : go.GoInt = 0;
    public var _feed : go.GoInt = 0;
    public var _vec : go.GoArray<go.GoInt64> = new go.GoArray<go.GoInt64>(607, 607).__setNumber64__();
    public function new(?_tap:go.GoInt, ?_feed:go.GoInt, ?_vec:go.GoArray<go.GoInt64>) {
        if (_tap != null) this._tap = _tap;
        if (_feed != null) this._feed = _feed;
        if (_vec != null) this._vec = _vec;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_tap", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_feed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_vec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, 607) }, optional : false }])));
    public function __copy__() {
        return new T_rngSource(_tap, _feed, _vec);
    }
}
