package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _newCBC(_b:go._internal.crypto.cipher.Cipher_block.Block, _iv:go.Slice<go.GoUInt8>):go.Ref<go._internal.crypto.cipher.Cipher_t_cbc.T_cbc> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L28"
        return (go.Go.setRef(({ _b : _b, _blockSize : _b.blockSize(), _iv : go._internal.bytes.Bytes_clone.clone(_iv), _tmp : (new go.Slice<go.GoUInt8>((_b.blockSize() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) } : go._internal.crypto.cipher.Cipher_t_cbc.T_cbc), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_cbcdott_cbc.__type__godot_internaldotcryptodotcipherdotCipher_t_cbcdotT_cbc })) : go.Ref<go._internal.crypto.cipher.Cipher_t_cbc.T_cbc>);
    }
