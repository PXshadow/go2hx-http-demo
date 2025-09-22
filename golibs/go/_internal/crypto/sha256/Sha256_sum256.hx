package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
function sum256(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L254"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L255"
            return go._internal.crypto.internal.boring.Boring_sha256.sHA256(_data)?.__copy__();
        };
        var _d:go._internal.crypto.sha256.Sha256_t_digest.T_digest = ({} : go._internal.crypto.sha256.Sha256_t_digest.T_digest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L258"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L259"
        _d.write(_data);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L260"
        return _d._checkSum()?.__copy__();
    }
