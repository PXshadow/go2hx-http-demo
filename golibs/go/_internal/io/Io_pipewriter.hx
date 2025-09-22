package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_pipewriter_static_extension.PipeWriter_static_extension) @:using(go._internal.io.Io_pipewriter_static_extension.PipeWriter_static_extension) class PipeWriter {
    public var _p : go.Ref<go._internal.io.Io_t_pipe.T_pipe> = (null : go.Ref<go._internal.io.Io_t_pipe.T_pipe>);
    public function new(?_p:go.Ref<go._internal.io.Io_t_pipe.T_pipe>) {
        if (_p != null) this._p = _p;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_p", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_pipedott_pipe.__type__godot_internaldotiodotIo_t_pipedotT_pipe }) }, optional : false }])));
    public function __copy__() {
        return new PipeWriter(_p);
    }
}
