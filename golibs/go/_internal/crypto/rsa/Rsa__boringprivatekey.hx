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
function _boringPrivateKey(_0:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/notboring.go#L15"
        throw new go.AnyInterface(("boringcrypto: not available" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
