package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_tracebuf_static_extension.T_traceBuf_static_extension) @:using(go._internal.runtime.Runtime_t_tracebuf_static_extension.T_traceBuf_static_extension) class T_traceBuf {
    @:embedded
    public var _traceBufHeader : go._internal.runtime.Runtime_t_tracebufheader.T_traceBufHeader = ({} : go._internal.runtime.Runtime_t_tracebufheader.T_traceBufHeader);
    public function new(?_traceBufHeader:go._internal.runtime.Runtime_t_tracebufheader.T_traceBufHeader) {
        if (_traceBufHeader != null) this._traceBufHeader = _traceBufHeader;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_traceBufHeader", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_tracebufheaderdott_tracebufheader.__type__godot_internaldotruntimedotRuntime_t_tracebufheaderdotT_traceBufHeader }, optional : false }])));
    public function __copy__() {
        return new T_traceBuf(_traceBufHeader);
    }
}
