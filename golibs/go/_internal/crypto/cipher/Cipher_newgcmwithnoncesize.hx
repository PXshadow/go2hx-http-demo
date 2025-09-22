package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function newGCMWithNonceSize(_cipher:go._internal.crypto.cipher.Cipher_block.Block, _size:go.GoInt):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L97"
        return go._internal.crypto.cipher.Cipher__newgcmwithnonceandtagsize._newGCMWithNonceAndTagSize(_cipher, _size, (16 : go.GoInt));
    }
