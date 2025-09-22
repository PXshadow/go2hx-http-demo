package go._internal.crypto.sha1;
import go._internal.crypto.Crypto;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
function sum(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L257"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L258"
            return go._internal.crypto.sha1.Sha1__boringsha1._boringSHA1(_data)?.__copy__();
        };
        var _d:go._internal.crypto.sha1.Sha1_t_digest.T_digest = ({} : go._internal.crypto.sha1.Sha1_t_digest.T_digest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L261"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L262"
        _d.write(_data);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L263"
        return _d._checkSum()?.__copy__();
    }
