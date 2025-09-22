package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
function _consumeUint64(_b:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoUInt64; } {
        _b[(7 : go.GoInt)];
        var _x = ((((((((_b[(7 : go.GoInt)] : go.GoUInt64) | ((_b[(6 : go.GoInt)] : go.GoUInt64) << (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(5 : go.GoInt)] : go.GoUInt64) << (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(4 : go.GoInt)] : go.GoUInt64) << (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(3 : go.GoInt)] : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(2 : go.GoInt)] : go.GoUInt64) << (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(1 : go.GoInt)] : go.GoUInt64) << (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(0 : go.GoInt)] : go.GoUInt64) << (56i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L113"
        return { _0 : (_b.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), _1 : _x };
    }
