package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_stackobjectbufhdr_static_extension.T_stackObjectBufHdr_static_extension) @:using(go._internal.runtime.Runtime_t_stackobjectbufhdr_static_extension.T_stackObjectBufHdr_static_extension) class T_stackObjectBufHdr {
    @:embedded
    public var _workbufhdr : go._internal.runtime.Runtime_t_workbufhdr.T_workbufhdr = ({} : go._internal.runtime.Runtime_t_workbufhdr.T_workbufhdr);
    public function new(?_workbufhdr:go._internal.runtime.Runtime_t_workbufhdr.T_workbufhdr) {
        if (_workbufhdr != null) this._workbufhdr = _workbufhdr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_workbufhdr", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_workbufhdrdott_workbufhdr.__type__godot_internaldotruntimedotRuntime_t_workbufhdrdotT_workbufhdr }, optional : false }])));
    public function __copy__() {
        return new T_stackObjectBufHdr(_workbufhdr);
    }
}
