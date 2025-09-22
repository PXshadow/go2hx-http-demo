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
function _bigIntEqual(_a:go.Ref<go._internal.math.big.Big_int_.Int_>, _b:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L149"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_a.bytes(), _b.bytes()) == ((1 : go.GoInt));
    }
