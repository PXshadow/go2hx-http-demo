package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _newCipherGeneric(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; } {
        var _n = ((_key.length) + (28 : go.GoInt) : go.GoInt);
        var _c = (new go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher((new go.Slice<go.GoUInt32>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt32>), (new go.Slice<go.GoUInt32>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt32>)) : go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L52"
        go._internal.crypto.aes.Aes__expandkeygo._expandKeyGo(_key, _c._enc, _c._dec);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L53"
        return { _0 : go.Go.asInterface((go.Go.setRef(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotaesdotaes_t_aescipherdott_aescipher.__type__godot_internaldotcryptodotaesdotAes_t_aescipherdotT_aesCipher })) : go.Ref<go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotaesdotaes_t_aescipherdott_aescipher.__type__godot_internaldotcryptodotaesdotAes_t_aescipherdotT_aesCipher })), _1 : (null : go.Error) };
    }
