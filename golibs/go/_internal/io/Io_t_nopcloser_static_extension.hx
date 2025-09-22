package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.T_nopCloser_asInterface) class T_nopCloser_static_extension {
    @:keep
    @:tdfield
    static public function close( _:go._internal.io.Io_t_nopcloser.T_nopCloser):go.Error {
        @:recv var _:go._internal.io.Io_t_nopcloser.T_nopCloser = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L685"
        return (null : go.Error);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.io.Io_t_nopcloser.T_nopCloser, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
}
