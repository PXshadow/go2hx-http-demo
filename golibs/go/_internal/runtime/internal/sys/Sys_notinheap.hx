package go._internal.runtime.internal.sys;
@:structInit @:using(go._internal.runtime.internal.sys.Sys_notinheap_static_extension.NotInHeap_static_extension) @:using(go._internal.runtime.internal.sys.Sys_notinheap_static_extension.NotInHeap_static_extension) class NotInHeap {
    @:optional
    public var __0 : go._internal.runtime.internal.sys.Sys_t_nih.T_nih = ({} : go._internal.runtime.internal.sys.Sys_t_nih.T_nih);
    public function new(?__0:go._internal.runtime.internal.sys.Sys_t_nih.T_nih) {
        if (__0 != null) this.__0 = __0;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotinternaldotsysdotsys_t_nihdott_nih.__type__godot_internaldotruntimedotinternaldotsysdotSys_t_nihdotT_nih }, optional : false }])));
    public function __copy__() {
        return new NotInHeap(__0);
    }
}
