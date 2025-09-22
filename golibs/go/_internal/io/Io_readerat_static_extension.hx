package go._internal.io;
import go._internal.errors.Errors;
@:keep class ReaderAt_static_extension {
    @:interfacetypeffun
    static public function readAt(t:go._internal.io.Io_readerat.ReaderAt, _p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return t.readAt(_p, _off);
}
