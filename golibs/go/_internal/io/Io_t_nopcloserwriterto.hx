package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_t_nopcloserwriterto_static_extension.T_nopCloserWriterTo_static_extension) @:using(go._internal.io.Io_t_nopcloserwriterto_static_extension.T_nopCloserWriterTo_static_extension) class T_nopCloserWriterTo {
    @:embedded
    public var reader : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public function new(?reader:go._internal.io.Io_reader.Reader) {
        if (reader != null) this.reader = reader;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "reader", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }])));
    public var read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check31 (this.reader ?? throw "null pointer dereference").read;
    public function __copy__() {
        return new T_nopCloserWriterTo(reader);
    }
}
