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
function _checkPub(_pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L96"
        if (({
            final value = (@:checkr _pub ?? throw "null pointer dereference").n;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L97"
            return go._internal.crypto.rsa.Rsa__errpublicmodulus._errPublicModulus;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L99"
        if (((@:checkr _pub ?? throw "null pointer dereference").e < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L100"
            return go._internal.crypto.rsa.Rsa__errpublicexponentsmall._errPublicExponentSmall;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L102"
        if (((@:checkr _pub ?? throw "null pointer dereference").e > (2147483647 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L103"
            return go._internal.crypto.rsa.Rsa__errpublicexponentlarge._errPublicExponentLarge;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L105"
        return (null : go.Error);
    }
