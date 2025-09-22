package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
function _nonZeroRandomBytes(_s:go.Slice<go.GoUInt8>, _random:go._internal.io.Io_reader.Reader):go.Error {
        var _err = (null : go.Error);
        {
            var __tmp__ = go._internal.io.Io_readfull.readFull(_random, _s);
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L235"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L236"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L239"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L240"
                while (_s[(_i : go.GoInt)] == ((0 : go.GoUInt8))) {
                    {
                        var __tmp__ = go._internal.io.Io_readfull.readFull(_random, (_s.__slice__(_i, (_i + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L242"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L243"
                        return _err;
                    };
                    _s[(_i : go.GoInt)] = (_s[(_i : go.GoInt)] ^ ((66 : go.GoUInt8)) : go.GoUInt8);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L251"
        return _err;
    }
