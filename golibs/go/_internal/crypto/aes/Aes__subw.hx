package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _subw(_w:go.GoUInt32):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L137"
        return (((((go._internal.crypto.aes.Aes__sbox0._sbox0[((_w >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox0._sbox0[(((_w >> (16i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox0._sbox0[(((_w >> (8i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (go._internal.crypto.aes.Aes__sbox0._sbox0[((_w & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
    }
