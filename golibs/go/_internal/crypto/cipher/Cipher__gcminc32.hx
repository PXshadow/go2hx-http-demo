package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _gcmInc32(_counterBlock:go.Ref<go.GoArray<go.GoUInt8>>):Void {
        var _ctr = (_counterBlock.__slice__((12 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L350"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32(_ctr, (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32(_ctr) + (1u32 : go.GoUInt32) : go.GoUInt32));
    }
