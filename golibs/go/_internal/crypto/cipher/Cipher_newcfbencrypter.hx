package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function newCFBEncrypter(_block:go._internal.crypto.cipher.Cipher_block.Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L57"
        return go._internal.crypto.cipher.Cipher__newcfb._newCFB(_block, _iv, false);
    }
