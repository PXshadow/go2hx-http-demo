package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_stackworkbuf_static_extension.T_stackWorkBuf_static_extension) @:using(go._internal.runtime.Runtime_t_stackworkbuf_static_extension.T_stackWorkBuf_static_extension) class T_stackWorkBuf {
    @:embedded
    public var _stackWorkBufHdr : go._internal.runtime.Runtime_t_stackworkbufhdr.T_stackWorkBufHdr = ({} : go._internal.runtime.Runtime_t_stackworkbufhdr.T_stackWorkBufHdr);
    public function new(?_stackWorkBufHdr:go._internal.runtime.Runtime_t_stackworkbufhdr.T_stackWorkBufHdr) {
        if (_stackWorkBufHdr != null) this._stackWorkBufHdr = _stackWorkBufHdr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_stackWorkBufHdr", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_stackworkbufhdrdott_stackworkbufhdr.__type__godot_internaldotruntimedotRuntime_t_stackworkbufhdrdotT_stackWorkBufHdr }, optional : false }])));
    public function __copy__() {
        return new T_stackWorkBuf(_stackWorkBufHdr);
    }
}
