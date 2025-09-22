package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.T_eofReader_asInterface) class T_eofReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _:go._internal.io.Io_t_eofreader.T_eofReader, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _:go._internal.io.Io_t_eofreader.T_eofReader = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L10"
        return { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
    }
}
