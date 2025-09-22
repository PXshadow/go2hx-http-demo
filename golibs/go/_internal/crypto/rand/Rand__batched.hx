package go._internal.crypto.rand;
import go._internal.syscall.js.Js;
import go._internal.io.Io;
import go._internal.errors.Errors;
import go._internal.crypto.internal.randutil.Randutil;
function _batched(_f:go.Slice<go.GoUInt8> -> go.Error, _readMax:go.GoInt):go.Slice<go.GoUInt8> -> go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand.go#L32"
        return function(_out:go.Slice<go.GoUInt8>):go.Error {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand.go#L33"
            while (((_out.length) > (0 : go.GoInt) : Bool)) {
                var _read = (_out.length : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand.go#L35"
                if ((_read > _readMax : Bool)) {
                    _read = _readMax;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand.go#L38"
                {
                    var _err = (_f((_out.__slice__(0, _read) : go.Slice<go.GoUInt8>)) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand.go#L39"
                        return _err;
                    };
                };
                _out = (_out.__slice__(_read) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand.go#L43"
            return (null : go.Error);
        };
    }
