package go._internal.io;
import go._internal.errors.Errors;
@:keep class Seeker_static_extension {
    @:interfacetypeffun
    static public function seek(t:go._internal.io.Io_seeker.Seeker, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return t.seek(_offset, _whence);
}
