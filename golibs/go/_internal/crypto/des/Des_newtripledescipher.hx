package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function newTripleDESCipher(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L74"
        if ((_key.length) != ((24 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L75"
            return { _0 : (null : go._internal.crypto.cipher.Cipher_block.Block), _1 : go.Go.asInterface((_key.length : go._internal.crypto.des.Des_keysizeerror.KeySizeError), _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_keysizeerrordotkeysizeerror.__type__godot_internaldotcryptodotdesdotDes_keysizeerrordotKeySizeError) };
        };
        var _c = (go.Go.setRef(({} : go._internal.crypto.des.Des_t_tripledescipher.T_tripleDESCipher), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_t_tripledescipherdott_tripledescipher.__type__godot_internaldotcryptodotdesdotDes_t_tripledescipherdotT_tripleDESCipher })) : go.Ref<go._internal.crypto.des.Des_t_tripledescipher.T_tripleDESCipher>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L79"
        (@:checkr _c ?? throw "null pointer dereference")._cipher1._generateSubkeys((_key.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L80"
        (@:checkr _c ?? throw "null pointer dereference")._cipher2._generateSubkeys((_key.__slice__((8 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L81"
        (@:checkr _c ?? throw "null pointer dereference")._cipher3._generateSubkeys((_key.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L82"
        return { _0 : go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_t_tripledescipherdott_tripledescipher.__type__godot_internaldotcryptodotdesdotDes_t_tripledescipherdotT_tripleDESCipher })), _1 : (null : go.Error) };
    }
