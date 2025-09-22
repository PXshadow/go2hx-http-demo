package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_stackobjectbuf_static_extension.T_stackObjectBuf_static_extension) @:using(go._internal.runtime.Runtime_t_stackobjectbuf_static_extension.T_stackObjectBuf_static_extension) class T_stackObjectBuf {
    @:embedded
    public var _stackObjectBufHdr : go._internal.runtime.Runtime_t_stackobjectbufhdr.T_stackObjectBufHdr = ({} : go._internal.runtime.Runtime_t_stackobjectbufhdr.T_stackObjectBufHdr);
    public function new(?_stackObjectBufHdr:go._internal.runtime.Runtime_t_stackobjectbufhdr.T_stackObjectBufHdr) {
        if (_stackObjectBufHdr != null) this._stackObjectBufHdr = _stackObjectBufHdr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_stackObjectBufHdr", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_stackobjectbufhdrdott_stackobjectbufhdr.__type__godot_internaldotruntimedotRuntime_t_stackobjectbufhdrdotT_stackObjectBufHdr }, optional : false }])));
    public function __copy__() {
        return new T_stackObjectBuf(_stackObjectBufHdr);
    }
}
