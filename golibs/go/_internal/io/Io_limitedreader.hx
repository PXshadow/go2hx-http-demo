package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_limitedreader_static_extension.LimitedReader_static_extension) @:using(go._internal.io.Io_limitedreader_static_extension.LimitedReader_static_extension) class LimitedReader {
    public var r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var n : go.GoInt64 = 0;
    public function new(?r:go._internal.io.Io_reader.Reader, ?n:go.GoInt64) {
        if (r != null) this.r = r;
        if (n != null) this.n = n;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }, { name : "n", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }])));
    public function __copy__() {
        return new LimitedReader(r, n);
    }
}
