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
function _incCounter(_c:go.Ref<go.GoArray<go.GoUInt8>>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L440"
        {
            _c[(3 : go.GoInt)]++;
            if (_c[(3 : go.GoInt)] != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L441"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L443"
        {
            _c[(2 : go.GoInt)]++;
            if (_c[(2 : go.GoInt)] != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L444"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L446"
        {
            _c[(1 : go.GoInt)]++;
            if (_c[(1 : go.GoInt)] != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L447"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L449"
        _c[(0 : go.GoInt)]++;
    }
