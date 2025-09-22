package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _rotw(_w:go.GoUInt32):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L144"
        return ((_w << (8i64 : go.GoUInt64) : go.GoUInt32) | (_w >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
    }
