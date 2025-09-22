package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:structInit @:using(go._internal.math.rand.Rand_rand_static_extension.Rand_static_extension) @:using(go._internal.math.rand.Rand_rand_static_extension.Rand_static_extension) class Rand {
    public var _src : go._internal.math.rand.Rand_source.Source = (null : go._internal.math.rand.Rand_source.Source);
    public var _s64 : go._internal.math.rand.Rand_source64.Source64 = (null : go._internal.math.rand.Rand_source64.Source64);
    public var _readVal : go.GoInt64 = 0;
    public var _readPos : go.GoInt8 = 0;
    public function new(?_src:go._internal.math.rand.Rand_source.Source, ?_s64:go._internal.math.rand.Rand_source64.Source64, ?_readVal:go.GoInt64, ?_readPos:go.GoInt8) {
        if (_src != null) this._src = _src;
        if (_s64 != null) this._s64 = _s64;
        if (_readVal != null) this._readVal = _readVal;
        if (_readPos != null) this._readPos = _readPos;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_src", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_sourcedotsource.__type__godot_internaldotmathdotranddotRand_sourcedotSource }, optional : false }, { name : "_s64", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_source64dotsource64.__type__godot_internaldotmathdotranddotRand_source64dotSource64 }, optional : false }, { name : "_readVal", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_readPos", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int8_kind) }, optional : false }])));
    public function __copy__() {
        return new Rand(_src, _s64, _readVal, _readPos);
    }
}
