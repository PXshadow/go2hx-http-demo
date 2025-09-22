package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_t_multireader_static_extension.T_multiReader_static_extension) @:using(go._internal.io.Io_t_multireader_static_extension.T_multiReader_static_extension) class T_multiReader {
    public var _readers : go.Slice<go._internal.io.Io_reader.Reader> = (null : go.Slice<go._internal.io.Io_reader.Reader>);
    public function new(?_readers:go.Slice<go._internal.io.Io_reader.Reader>) {
        if (_readers != null) this._readers = _readers;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_readers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }) }, optional : false }])));
    public function __copy__() {
        return new T_multiReader(_readers);
    }
}
