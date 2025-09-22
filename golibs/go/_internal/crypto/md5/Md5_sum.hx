package go._internal.crypto.md5;
import go._internal.crypto.Crypto;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
function sum(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> {
        var _d:go._internal.crypto.md5.Md5_t_digest.T_digest = ({} : go._internal.crypto.md5.Md5_t_digest.T_digest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L180"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L181"
        _d.write(_data);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L182"
        return _d._checkSum()?.__copy__();
    }
