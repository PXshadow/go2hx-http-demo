package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_scavchunkdata_static_extension.T_scavChunkData_static_extension) @:using(go._internal.runtime.Runtime_t_scavchunkdata_static_extension.T_scavChunkData_static_extension) class T_scavChunkData {
    @:embedded
    public var _scavChunkFlags : go._internal.runtime.Runtime_t_scavchunkflags.T_scavChunkFlags = ((0 : go.GoUInt8) : go._internal.runtime.Runtime_t_scavchunkflags.T_scavChunkFlags);
    public function new(?_scavChunkFlags:go._internal.runtime.Runtime_t_scavchunkflags.T_scavChunkFlags) {
        if (_scavChunkFlags != null) this._scavChunkFlags = _scavChunkFlags;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_scavChunkFlags", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_scavchunkflagsdott_scavchunkflags.__type__godot_internaldotruntimedotRuntime_t_scavchunkflagsdotT_scavChunkFlags }, optional : false }])));
    public function __copy__() {
        return new T_scavChunkData(_scavChunkFlags);
    }
}
