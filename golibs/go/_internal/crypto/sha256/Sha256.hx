package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.crypto.sha256.Sha256___k.__K;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L18"
            go._internal.crypto.Crypto_registerhash.registerHash((4u32 : go._internal.crypto.Crypto_hash.Hash), go._internal.crypto.sha256.Sha256_new224.new224);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L19"
            go._internal.crypto.Crypto_registerhash.registerHash((5u32 : go._internal.crypto.Crypto_hash.Hash), go._internal.crypto.sha256.Sha256_new_.new_);
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
