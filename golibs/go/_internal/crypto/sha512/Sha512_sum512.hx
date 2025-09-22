package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
function sum512(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L344"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L345"
            return go._internal.crypto.internal.boring.Boring_sha512.sHA512(_data)?.__copy__();
        };
        var _d = ({ _function : (7u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.sha512.Sha512_t_digest.T_digest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L348"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L349"
        _d.write(_data);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L350"
        return _d._checkSum()?.__copy__();
    }
