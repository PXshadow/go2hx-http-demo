package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
function sum224(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L265"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L266"
            return go._internal.crypto.internal.boring.Boring_sha224.sHA224(_data)?.__copy__();
        };
        var _d:go._internal.crypto.sha256.Sha256_t_digest.T_digest = ({} : go._internal.crypto.sha256.Sha256_t_digest.T_digest);
        _d._is224 = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L270"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L271"
        _d.write(_data);
        var _sum = _d._checkSum()?.__copy__();
        var _ap = ((_sum.__slice__(0) : go.Slice<go.GoUInt8>) : go.Ref<go.GoArray<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L274"
        return (_ap : go.GoArray<go.GoUInt8>)?.__copy__();
    }
