package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _newCBCGenericEncrypter(_b:go._internal.crypto.cipher.Cipher_block.Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L64"
        if ((_iv.length) != (_b.blockSize())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L65"
            throw new go.AnyInterface(("cipher.NewCBCEncrypter: IV length must equal block size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L67"
        return go.Go.asInterface((({
            final e = go._internal.crypto.cipher.Cipher__newcbc._newCBC(_b, _iv);
            ({ _b : e._b, _blockSize : e._blockSize, _iv : e._iv, _tmp : e._tmp } : go._internal.crypto.cipher.Cipher_t_cbcencrypter.T_cbcEncrypter);
        })), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_cbcencrypterdott_cbcencrypter.__type__godot_internaldotcryptodotcipherdotCipher_t_cbcencrypterdotT_cbcEncrypter }));
    }
