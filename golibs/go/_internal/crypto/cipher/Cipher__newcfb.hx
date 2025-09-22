package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _newCFB(_block:go._internal.crypto.cipher.Cipher_block.Block, _iv:go.Slice<go.GoUInt8>, _decrypt:Bool):go._internal.crypto.cipher.Cipher_stream.Stream {
        var _blockSize = (_block.blockSize() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L69"
        if ((_iv.length) != (_blockSize)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L71"
            throw new go.AnyInterface(("cipher.newCFB: IV length must equal block size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _x = (go.Go.setRef(({ _b : _block, _out : (new go.Slice<go.GoUInt8>((_blockSize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _next : (new go.Slice<go.GoUInt8>((_blockSize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _outUsed : _blockSize, _decrypt : _decrypt } : go._internal.crypto.cipher.Cipher_t_cfb.T_cfb), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_cfbdott_cfb.__type__godot_internaldotcryptodotcipherdotCipher_t_cfbdotT_cfb })) : go.Ref<go._internal.crypto.cipher.Cipher_t_cfb.T_cfb>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L80"
        (@:checkr _x ?? throw "null pointer dereference")._next.__copyTo__(_iv);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L82"
        return go.Go.asInterface(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_cfbdott_cfb.__type__godot_internaldotcryptodotcipherdotCipher_t_cfbdotT_cfb }));
    }
