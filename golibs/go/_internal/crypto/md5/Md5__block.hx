package go._internal.crypto.md5;
import go._internal.crypto.Crypto;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
function _block(_dig:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5block_generic.go#L12"
        go._internal.crypto.md5.Md5__blockgeneric._blockGeneric(_dig, _p);
    }
