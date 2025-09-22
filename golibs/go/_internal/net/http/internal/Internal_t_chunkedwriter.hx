package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.net.http.internal.Internal_t_chunkedwriter_static_extension.T_chunkedWriter_static_extension) @:using(go._internal.net.http.internal.Internal_t_chunkedwriter_static_extension.T_chunkedWriter_static_extension) class T_chunkedWriter {
    public var wire : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public function new(?wire:go._internal.io.Io_writer.Writer) {
        if (wire != null) this.wire = wire;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "wire", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }])));
    public function __copy__() {
        return new T_chunkedWriter(wire);
    }
}
