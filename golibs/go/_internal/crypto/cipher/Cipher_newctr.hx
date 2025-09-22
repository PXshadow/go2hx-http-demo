package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function newCTR(_block:go._internal.crypto.cipher.Cipher_block.Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L40"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _block;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_blockdotblock.__type__godot_internaldotcryptodotcipherdotCipher_blockdotBlock)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_ctrabledott_ctrable.__type__godot_internaldotcryptodotcipherdotCipher_t_ctrabledotT_ctrAble) : go._internal.crypto.cipher.Cipher_t_ctrable.T_ctrAble), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.crypto.cipher.Cipher_t_ctrable.T_ctrAble), _1 : false };
            }, _ctr = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L41"
                return _ctr.newCTR(_iv);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L43"
        if ((_iv.length) != (_block.blockSize())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L44"
            throw new go.AnyInterface(("cipher.NewCTR: IV length must equal block size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _bufSize = (512 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L47"
        if ((_bufSize < _block.blockSize() : Bool)) {
            _bufSize = _block.blockSize();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L50"
        return go.Go.asInterface((go.Go.setRef(({ _b : _block, _ctr : go._internal.bytes.Bytes_clone.clone(_iv), _out : (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _bufSize).__setNumber32__() : go.Slice<go.GoUInt8>), _outUsed : (0 : go.GoInt) } : go._internal.crypto.cipher.Cipher_t_ctr.T_ctr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_ctrdott_ctr.__type__godot_internaldotcryptodotcipherdotCipher_t_ctrdotT_ctr })) : go.Ref<go._internal.crypto.cipher.Cipher_t_ctr.T_ctr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_ctrdott_ctr.__type__godot_internaldotcryptodotcipherdotCipher_t_ctrdotT_ctr }));
    }
