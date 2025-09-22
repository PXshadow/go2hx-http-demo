package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.crypto.sha512.Sha512___k.__K;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L22"
            go._internal.crypto.Crypto_registerhash.registerHash((6u32 : go._internal.crypto.Crypto_hash.Hash), go._internal.crypto.sha512.Sha512_new384.new384);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L23"
            go._internal.crypto.Crypto_registerhash.registerHash((7u32 : go._internal.crypto.Crypto_hash.Hash), go._internal.crypto.sha512.Sha512_new_.new_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L24"
            go._internal.crypto.Crypto_registerhash.registerHash((14u32 : go._internal.crypto.Crypto_hash.Hash), go._internal.crypto.sha512.Sha512_new512_224.new512_224);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L25"
            go._internal.crypto.Crypto_registerhash.registerHash((15u32 : go._internal.crypto.Crypto_hash.Hash), go._internal.crypto.sha512.Sha512_new512_256.new512_256);
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
