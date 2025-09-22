package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function newCBCDecrypter(_b:go._internal.crypto.cipher.Cipher_block.Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L121"
        if ((_iv.length) != (_b.blockSize())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L122"
            throw new go.AnyInterface(("cipher.NewCBCDecrypter: IV length must equal block size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L124"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _b;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_blockdotblock.__type__godot_internaldotcryptodotcipherdotCipher_blockdotBlock)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_cbcdecabledott_cbcdecable.__type__godot_internaldotcryptodotcipherdotCipher_t_cbcdecabledotT_cbcDecAble) : go._internal.crypto.cipher.Cipher_t_cbcdecable.T_cbcDecAble), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.crypto.cipher.Cipher_t_cbcdecable.T_cbcDecAble), _1 : false };
            }, _cbc = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L125"
                return _cbc.newCBCDecrypter(_iv);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L127"
        return go.Go.asInterface((({
            final e = go._internal.crypto.cipher.Cipher__newcbc._newCBC(_b, _iv);
            ({ _b : e._b, _blockSize : e._blockSize, _iv : e._iv, _tmp : e._tmp } : go._internal.crypto.cipher.Cipher_t_cbcdecrypter.T_cbcDecrypter);
        })), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_cbcdecrypterdott_cbcdecrypter.__type__godot_internaldotcryptodotcipherdotCipher_t_cbcdecrypterdotT_cbcDecrypter }));
    }
