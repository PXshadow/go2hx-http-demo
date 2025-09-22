package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _gcmAdd(_x:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>, _y:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>):go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L258"
        return (new go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement(((@:checkr _x ?? throw "null pointer dereference")._low ^ (@:checkr _y ?? throw "null pointer dereference")._low : go.GoUInt64), ((@:checkr _x ?? throw "null pointer dereference")._high ^ (@:checkr _y ?? throw "null pointer dereference")._high : go.GoUInt64)) : go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement);
    }
