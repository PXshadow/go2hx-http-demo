package go._internal.io;
import go._internal.errors.Errors;
@:keep class WriterAt_static_extension {
    @:interfacetypeffun
    static public function writeAt(t:go._internal.io.Io_writerat.WriterAt, _p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return t.writeAt(_p, _off);
}
