package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _unpack(_x:go.GoUInt64):go.GoUInt64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L251"
        return ((((((((((((_x >> (6i64 : go.GoUInt64) : go.GoUInt64)) & (255i64 : go.GoUInt64) : go.GoUInt64)) << (0i64 : go.GoUInt64) : go.GoUInt64) | (((((_x >> (18i64 : go.GoUInt64) : go.GoUInt64)) & (255i64 : go.GoUInt64) : go.GoUInt64)) << (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (((((_x >> (30i64 : go.GoUInt64) : go.GoUInt64)) & (255i64 : go.GoUInt64) : go.GoUInt64)) << (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (((((_x >> (42i64 : go.GoUInt64) : go.GoUInt64)) & (255i64 : go.GoUInt64) : go.GoUInt64)) << (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (((((_x >> (0i64 : go.GoUInt64) : go.GoUInt64)) & (255i64 : go.GoUInt64) : go.GoUInt64)) << (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (((((_x >> (12i64 : go.GoUInt64) : go.GoUInt64)) & (255i64 : go.GoUInt64) : go.GoUInt64)) << (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (((((_x >> (24i64 : go.GoUInt64) : go.GoUInt64)) & (255i64 : go.GoUInt64) : go.GoUInt64)) << (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (((((_x >> (36i64 : go.GoUInt64) : go.GoUInt64)) & (255i64 : go.GoUInt64) : go.GoUInt64)) << (56i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
    }
