package go._internal.io;
import go._internal.errors.Errors;
@:keep class Reader_static_extension {
    @:interfacetypeffun
    static public function read(t:go._internal.io.Io_reader.Reader, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return t.read(_p);
}
