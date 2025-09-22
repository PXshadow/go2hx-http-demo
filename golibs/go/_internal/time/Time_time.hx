package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.time.Time_time_static_extension.Time_static_extension) @:using(go._internal.time.Time_time_static_extension.Time_static_extension) class Time {
    public var _wall : go.GoUInt64 = 0;
    public var _ext : go.GoInt64 = 0;
    public var _loc : go.Ref<go._internal.time.Time_location.Location> = (null : go.Ref<go._internal.time.Time_location.Location>);
    public function new(?_wall:go.GoUInt64, ?_ext:go.GoInt64, ?_loc:go.Ref<go._internal.time.Time_location.Location>) {
        if (_wall != null) this._wall = _wall;
        if (_ext != null) this._ext = _ext;
        if (_loc != null) this._loc = _loc;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_wall", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_ext", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_loc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation }) }, optional : false }])));
    public function __copy__() {
        return new Time(_wall, _ext, _loc);
    }
}
