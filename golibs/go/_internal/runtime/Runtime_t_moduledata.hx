package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_moduledata_static_extension.T_moduledata_static_extension) @:using(go._internal.runtime.Runtime_t_moduledata_static_extension.T_moduledata_static_extension) class T_moduledata {
    @:embedded
    public var notInHeap : go._internal.runtime.internal.sys.Sys_notinheap.NotInHeap = ({} : go._internal.runtime.internal.sys.Sys_notinheap.NotInHeap);
    public function new(?notInHeap:go._internal.runtime.internal.sys.Sys_notinheap.NotInHeap) {
        if (notInHeap != null) this.notInHeap = notInHeap;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "notInHeap", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotinternaldotsysdotsys_notinheapdotnotinheap.__type__godot_internaldotruntimedotinternaldotsysdotSys_notinheapdotNotInHeap }, optional : false }])));
    public function __copy__() {
        return new T_moduledata(notInHeap);
    }
}
