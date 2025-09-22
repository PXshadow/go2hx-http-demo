package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _reverseBits(_i:go.GoInt):go.GoInt {
        _i = (((((_i << (2i64 : go.GoUInt64) : go.GoInt)) & (12 : go.GoInt) : go.GoInt)) | ((((_i >> (2i64 : go.GoUInt64) : go.GoInt)) & (3 : go.GoInt) : go.GoInt)) : go.GoInt);
        _i = (((((_i << (1i64 : go.GoUInt64) : go.GoInt)) & (10 : go.GoInt) : go.GoInt)) | ((((_i >> (1i64 : go.GoUInt64) : go.GoInt)) & (5 : go.GoInt) : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L252"
        return _i;
    }
