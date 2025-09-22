package go._internal.io;
import go._internal.errors.Errors;
@:keep class Writer_static_extension {
    @:interfacetypeffun
    static public function write(t:go._internal.io.Io_writer.Writer, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return t.write(_p);
}
