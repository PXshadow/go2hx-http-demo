package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _newGCMWithNonceAndTagSize(_cipher:go._internal.crypto.cipher.Cipher_block.Block, _nonceSize:go.GoInt, _tagSize:go.GoInt):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L113"
        if (((_tagSize < (12 : go.GoInt) : Bool) || (_tagSize > (16 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L114"
            return { _0 : (null : go._internal.crypto.cipher.Cipher_aead.AEAD), _1 : go._internal.errors.Errors_new_.new_(("cipher: incorrect tag size given to GCM" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L117"
        if ((_nonceSize <= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L118"
            return { _0 : (null : go._internal.crypto.cipher.Cipher_aead.AEAD), _1 : go._internal.errors.Errors_new_.new_(("cipher: the nonce can\'t have zero length, or the security of the key will be immediately compromised" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L121"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _cipher;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_blockdotblock.__type__godot_internaldotcryptodotcipherdotCipher_blockdotBlock)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmabledott_gcmable.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmabledotT_gcmAble) : go._internal.crypto.cipher.Cipher_t_gcmable.T_gcmAble), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.crypto.cipher.Cipher_t_gcmable.T_gcmAble), _1 : false };
            }, _cipher = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L122"
                return _cipher.newGCM(_nonceSize, _tagSize);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L125"
        if (_cipher.blockSize() != ((16 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L126"
            return { _0 : (null : go._internal.crypto.cipher.Cipher_aead.AEAD), _1 : go._internal.errors.Errors_new_.new_(("cipher: NewGCM requires 128-bit block cipher" : go.GoString)) };
        };
        var _key:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L130"
        _cipher.encrypt((_key.__slice__(0) : go.Slice<go.GoUInt8>), (_key.__slice__(0) : go.Slice<go.GoUInt8>));
        var _g = (go.Go.setRef(({ _cipher : _cipher, _nonceSize : _nonceSize, _tagSize : _tagSize } : go._internal.crypto.cipher.Cipher_t_gcm.T_gcm), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmdott_gcm.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmdotT_gcm })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>);
        var _x = (new go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement(go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64((_key.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64((_key.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>))) : go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement);
        (@:checkr _g ?? throw "null pointer dereference")._productTable[(go._internal.crypto.cipher.Cipher__reversebits._reverseBits((1 : go.GoInt)) : go.GoInt)] = _x?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L145"
        {
            var _i = (2 : go.GoInt);
            while ((_i < (16 : go.GoInt) : Bool)) {
                (@:checkr _g ?? throw "null pointer dereference")._productTable[(go._internal.crypto.cipher.Cipher__reversebits._reverseBits(_i) : go.GoInt)] = go._internal.crypto.cipher.Cipher__gcmdouble._gcmDouble((go.Go.setRef((@:checkr _g ?? throw "null pointer dereference")._productTable[(go._internal.crypto.cipher.Cipher__reversebits._reverseBits((_i / (2 : go.GoInt) : go.GoInt)) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>)).__copy__();
(@:checkr _g ?? throw "null pointer dereference")._productTable[(go._internal.crypto.cipher.Cipher__reversebits._reverseBits((_i + (1 : go.GoInt) : go.GoInt)) : go.GoInt)] = go._internal.crypto.cipher.Cipher__gcmadd._gcmAdd((go.Go.setRef((@:checkr _g ?? throw "null pointer dereference")._productTable[(go._internal.crypto.cipher.Cipher__reversebits._reverseBits(_i) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>), (go.Go.setRef(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>)).__copy__();
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L150"
        return { _0 : go.Go.asInterface(_g, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmdott_gcm.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmdotT_gcm })), _1 : (null : go.Error) };
    }
