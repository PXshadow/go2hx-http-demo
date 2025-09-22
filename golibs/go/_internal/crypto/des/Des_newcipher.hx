package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function newCipher(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L30"
        if ((_key.length) != ((8 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L31"
            return { _0 : (null : go._internal.crypto.cipher.Cipher_block.Block), _1 : go.Go.asInterface((_key.length : go._internal.crypto.des.Des_keysizeerror.KeySizeError), _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_keysizeerrordotkeysizeerror.__type__godot_internaldotcryptodotdesdotDes_keysizeerrordotKeySizeError) };
        };
        var _c = (go.Go.setRef(({} : go._internal.crypto.des.Des_t_descipher.T_desCipher), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_t_descipherdott_descipher.__type__godot_internaldotcryptodotdesdotDes_t_descipherdotT_desCipher })) : go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L35"
        _c._generateSubkeys(_key);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L36"
        return { _0 : go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_t_descipherdott_descipher.__type__godot_internaldotcryptodotdesdotDes_t_descipherdotT_desCipher })), _1 : (null : go.Error) };
    }
