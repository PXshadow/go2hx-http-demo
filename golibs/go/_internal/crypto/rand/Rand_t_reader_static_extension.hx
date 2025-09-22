package go._internal.crypto.rand;
import go._internal.syscall.js.Js;
import go._internal.io.Io;
import go._internal.errors.Errors;
import go._internal.crypto.internal.randutil.Randutil;
@:keep @:allow(go._internal.crypto.rand.Rand.T_reader_asInterface) class T_reader_static_extension {
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<go._internal.crypto.rand.Rand_t_reader.T_reader>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.crypto.rand.Rand_t_reader.T_reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand_js.go#L31"
        {
            var _err = (go._internal.crypto.rand.Rand__batchedgetrandom._batchedGetRandom(_b) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand_js.go#L32"
                return { _0 : (0 : go.GoInt), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand_js.go#L34"
        return { _0 : (_b.length), _1 : (null : go.Error) };
    }
}
