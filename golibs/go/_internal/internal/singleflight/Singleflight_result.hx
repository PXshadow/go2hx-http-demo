package go._internal.internal.singleflight;
@:structInit @:using(go._internal.internal.singleflight.Singleflight_result_static_extension.Result_static_extension) @:using(go._internal.internal.singleflight.Singleflight_result_static_extension.Result_static_extension) class Result {
    public var val : go.AnyInterface = (null : go.AnyInterface);
    public var err : go.Error = (null : go.Error);
    public var shared : Bool = false;
    public function new(?val:go.AnyInterface, ?err:go.Error, ?shared:Bool) {
        if (val != null) this.val = val;
        if (err != null) this.err = err;
        if (shared != null) this.shared = shared;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "val", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "shared", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Result(val, err, shared);
    }
}
