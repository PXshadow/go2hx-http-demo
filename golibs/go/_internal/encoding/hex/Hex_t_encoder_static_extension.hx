package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.encoding.hex.Hex.T_encoder_asInterface) class T_encoder_static_extension {
    @:keep
    @:tdfield
    static public function write( _e:go.Ref<go._internal.encoding.hex.Hex_t_encoder.T_encoder>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _e:go.Ref<go._internal.encoding.hex.Hex_t_encoder.T_encoder> = _e;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L160"
        while ((((_p.length) > (0 : go.GoInt) : Bool) && ((@:checkr _e ?? throw "null pointer dereference")._err == null) : Bool)) {
            var _chunkSize = (512 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L162"
            if (((_p.length) < _chunkSize : Bool)) {
                _chunkSize = (_p.length);
            };
            var _written:go.GoInt = (0 : go.GoInt);
            var _encoded = (go._internal.encoding.hex.Hex_encode.encode(((@:checkr _e ?? throw "null pointer dereference")._out.__slice__(0) : go.Slice<go.GoUInt8>), (_p.__slice__(0, _chunkSize) : go.Slice<go.GoUInt8>)) : go.GoInt);
            {
                var __tmp__ = (@:checkr _e ?? throw "null pointer dereference")._w.write(((@:checkr _e ?? throw "null pointer dereference")._out.__slice__(0, _encoded) : go.Slice<go.GoUInt8>));
                _written = @:tmpset0 __tmp__._0;
                (@:checkr _e ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            _n = (_n + ((_written / (2 : go.GoInt) : go.GoInt)) : go.GoInt);
            _p = (_p.__slice__(_chunkSize) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L172"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _e ?? throw "null pointer dereference")._err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
