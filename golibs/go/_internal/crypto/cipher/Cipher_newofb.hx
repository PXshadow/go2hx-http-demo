package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function newOFB(_b:go._internal.crypto.cipher.Cipher_block.Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream {
        var _blockSize = (_b.blockSize() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L26"
        if ((_iv.length) != (_blockSize)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L27"
            throw new go.AnyInterface(("cipher.NewOFB: IV length must equal block size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _bufSize = (512 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L30"
        if ((_bufSize < _blockSize : Bool)) {
            _bufSize = _blockSize;
        };
        var _x = (go.Go.setRef(({ _b : _b, _cipher : (new go.Slice<go.GoUInt8>((_blockSize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _out : (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _bufSize).__setNumber32__() : go.Slice<go.GoUInt8>), _outUsed : (0 : go.GoInt) } : go._internal.crypto.cipher.Cipher_t_ofb.T_ofb), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_ofbdott_ofb.__type__godot_internaldotcryptodotcipherdotCipher_t_ofbdotT_ofb })) : go.Ref<go._internal.crypto.cipher.Cipher_t_ofb.T_ofb>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L40"
        (@:checkr _x ?? throw "null pointer dereference")._cipher.__copyTo__(_iv);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L41"
        return go.Go.asInterface(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_ofbdott_ofb.__type__godot_internaldotcryptodotcipherdotCipher_t_ofbdotT_ofb }));
    }
