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
function decryptOAEP(_hash:go._internal.hash.Hash_hash.Hash, _random:go._internal.io.Io_reader.Reader, _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _ciphertext:go.Slice<go.GoUInt8>, _label:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L709"
        return go._internal.crypto.rsa.Rsa__decryptoaep._decryptOAEP(_hash, _hash, _random, _priv, _ciphertext, _label);
    }
