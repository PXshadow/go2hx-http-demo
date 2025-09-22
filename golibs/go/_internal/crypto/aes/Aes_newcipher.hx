package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function newCipher(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; } {
        var _k = (_key.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L35"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _k;
                    if (__value__ == ((16 : go.GoInt)) || __value__ == ((24 : go.GoInt)) || __value__ == ((32 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L39"
                        break;
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L37"
                        return { _0 : (null : go._internal.crypto.cipher.Cipher_block.Block), _1 : go.Go.asInterface((_k : go._internal.crypto.aes.Aes_keysizeerror.KeySizeError), _internal.gotype.Gotype___type__godot_internaldotcryptodotaesdotaes_keysizeerrordotkeysizeerror.__type__godot_internaldotcryptodotaesdotAes_keysizeerrordotKeySizeError) };
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L41"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L42"
            return go._internal.crypto.internal.boring.Boring_newaescipher.newAESCipher(_key);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L44"
        return go._internal.crypto.aes.Aes__newcipher._newCipher(_key);
    }
