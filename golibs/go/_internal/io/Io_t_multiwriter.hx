package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_t_multiwriter_static_extension.T_multiWriter_static_extension) @:using(go._internal.io.Io_t_multiwriter_static_extension.T_multiWriter_static_extension) class T_multiWriter {
    public var _writers : go.Slice<go._internal.io.Io_writer.Writer> = (null : go.Slice<go._internal.io.Io_writer.Writer>);
    public function new(?_writers:go.Slice<go._internal.io.Io_writer.Writer>) {
        if (_writers != null) this._writers = _writers;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_writers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }) }, optional : false }])));
    public function __copy__() {
        return new T_multiWriter(_writers);
    }
}
