package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
function sum512_256(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> {
        var _d = ({ _function : (15u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.sha512.Sha512_t_digest.T_digest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L379"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L380"
        _d.write(_data);
        var _sum = _d._checkSum()?.__copy__();
        var _ap = ((_sum.__slice__(0) : go.Slice<go.GoUInt8>) : go.Ref<go.GoArray<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L383"
        return (_ap : go.GoArray<go.GoUInt8>)?.__copy__();
    }
