package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _newCBCGenericDecrypter(_b:go._internal.crypto.cipher.Cipher_block.Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L135"
        if ((_iv.length) != (_b.blockSize())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L136"
            throw new go.AnyInterface(("cipher.NewCBCDecrypter: IV length must equal block size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L138"
        return go.Go.asInterface((({
            final e = go._internal.crypto.cipher.Cipher__newcbc._newCBC(_b, _iv);
            ({ _b : e._b, _blockSize : e._blockSize, _iv : e._iv, _tmp : e._tmp } : go._internal.crypto.cipher.Cipher_t_cbcdecrypter.T_cbcDecrypter);
        })), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_cbcdecrypterdott_cbcdecrypter.__type__godot_internaldotcryptodotcipherdotCipher_t_cbcdecrypterdotT_cbcDecrypter }));
    }
