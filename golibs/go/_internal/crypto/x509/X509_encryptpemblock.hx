package go._internal.crypto.x509;
import go._internal.crypto.des.Des;
import go._internal.crypto.aes.Aes;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.utf16.Utf16;
import go._internal.fmt.Fmt;
import go._internal.bytes.Bytes;
import go._internal.encoding.asn1.Asn1;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.net.url.Url;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.encoding.hex.Hex;
import go._internal.crypto.cipher.Cipher;
import go._internal.io.Io;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.crypto.rsa.Rsa;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.sha1.Sha1;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.md5.Md5;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function encryptPEMBlock(_rand:go._internal.io.Io_reader.Reader, _blockType:go.GoString, _data:go.Slice<go.GoUInt8>, _password:go.Slice<go.GoUInt8>, _alg:go._internal.crypto.x509.X509_pemcipher.PEMCipher):{ var _0 : go.Ref<go._internal.encoding.pem.Pem_block.Block>; var _1 : go.Error; } {
        var _ciph = go._internal.crypto.x509.X509__cipherbykey._cipherByKey(_alg);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L197"
        if (({
            final value = _ciph;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L198"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: unknown encryption mode" : go.GoString)) };
        };
        var _iv = (new go.Slice<go.GoUInt8>(((@:checkr _ciph ?? throw "null pointer dereference")._blockSize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L201"
        {
            var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _iv), __1:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L202"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_((("x509: cannot generate IV: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
            };
        };
        var _key = (@:checkr _ciph ?? throw "null pointer dereference")._deriveKey(_password, (_iv.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>));
        var __tmp__ = (@:checkr _ciph ?? throw "null pointer dereference")._cipherFunc(_key), _block:go._internal.crypto.cipher.Cipher_block.Block = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L208"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L209"
            return { _0 : null, _1 : _err };
        };
        var _enc = (go._internal.crypto.cipher.Cipher_newcbcencrypter.newCBCEncrypter(_block, _iv) : go._internal.crypto.cipher.Cipher_blockmode.BlockMode);
        var _pad = ((@:checkr _ciph ?? throw "null pointer dereference")._blockSize - ((_data.length) % (@:checkr _ciph ?? throw "null pointer dereference")._blockSize : go.GoInt) : go.GoInt);
        var _encrypted = (new go.Slice<go.GoUInt8>((_data.length : go.GoInt).toBasic(), ((_data.length) + _pad : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L217"
        _encrypted.__copyTo__(_data);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L219"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _pad : Bool)) {
                _encrypted = (_encrypted.__append__((_pad : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L222"
        _enc.cryptBlocks(_encrypted, _encrypted);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L224"
        return { _0 : (go.Go.setRef(({ type : _blockType?.__copy__(), headers : ({
            final x = new go.GoMap.GoStringMap<go.GoString>();
            x.__defaultValue__ = () -> ("" : go.GoString);
            x.set(("Proc-Type" : go.GoString), ("4,ENCRYPTED" : go.GoString));
x.set(("DEK-Info" : go.GoString), (((@:checkr _ciph ?? throw "null pointer dereference")._name + ("," : go.GoString)?.__copy__() : go.GoString) + go._internal.encoding.hex.Hex_encodetostring.encodeToString(_iv)?.__copy__() : go.GoString));
            x;
        } : go.GoMap<go.GoString, go.GoString>), bytes : _encrypted } : go._internal.encoding.pem.Pem_block.Block), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotpemdotpem_blockdotblock.__type__godot_internaldotencodingdotpemdotPem_blockdotBlock })) : go.Ref<go._internal.encoding.pem.Pem_block.Block>), _1 : (null : go.Error) };
    }
