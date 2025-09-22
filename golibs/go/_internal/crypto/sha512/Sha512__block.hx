package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
function _block(_dig:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512block_generic.go#L10"
        go._internal.crypto.sha512.Sha512__blockgeneric._blockGeneric(_dig, _p);
    }
