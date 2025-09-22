package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
function sum384(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L355"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L356"
            return go._internal.crypto.internal.boring.Boring_sha384.sHA384(_data)?.__copy__();
        };
        var _d = ({ _function : (6u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.sha512.Sha512_t_digest.T_digest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L359"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L360"
        _d.write(_data);
        var _sum = _d._checkSum()?.__copy__();
        var _ap = ((_sum.__slice__(0) : go.Slice<go.GoUInt8>) : go.Ref<go.GoArray<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L363"
        return (_ap : go.GoArray<go.GoUInt8>)?.__copy__();
    }
