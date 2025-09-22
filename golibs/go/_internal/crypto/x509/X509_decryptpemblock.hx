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
function decryptPEMBlock(_b:go.Ref<go._internal.encoding.pem.Pem_block.Block>, _password:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var __tmp__ = ((@:checkr _b ?? throw "null pointer dereference").headers != null && (@:checkr _b ?? throw "null pointer dereference").headers.__exists__(("DEK-Info" : go.GoString)) ? { _0 : (@:checkr _b ?? throw "null pointer dereference").headers[("DEK-Info" : go.GoString)], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _dek:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L126"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L127"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: no DEK-Info header in block" : go.GoString)) };
        };
        var __tmp__ = go._internal.strings.Strings_cut.cut(_dek?.__copy__(), ("," : go.GoString)), _mode:go.GoString = __tmp__._0, _hexIV:go.GoString = __tmp__._1, _ok:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L131"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L132"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: malformed DEK-Info header" : go.GoString)) };
        };
        var _ciph = go._internal.crypto.x509.X509__cipherbyname._cipherByName(_mode?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L136"
        if (({
            final value = _ciph;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L137"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: unknown encryption mode" : go.GoString)) };
        };
        var __tmp__ = go._internal.encoding.hex.Hex_decodestring.decodeString(_hexIV?.__copy__()), _iv:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L140"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L141"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L143"
        if ((_iv.length) != ((@:checkr _ciph ?? throw "null pointer dereference")._blockSize)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L144"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: incorrect IV size" : go.GoString)) };
        };
        var _key = (@:checkr _ciph ?? throw "null pointer dereference")._deriveKey(_password, (_iv.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>));
        var __tmp__ = (@:checkr _ciph ?? throw "null pointer dereference")._cipherFunc(_key), _block:go._internal.crypto.cipher.Cipher_block.Block = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L151"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L152"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L155"
        if ((((@:checkr _b ?? throw "null pointer dereference").bytes.length) % _block.blockSize() : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L156"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: encrypted PEM data is not a multiple of the block size" : go.GoString)) };
        };
        var _data = (new go.Slice<go.GoUInt8>(((@:checkr _b ?? throw "null pointer dereference").bytes.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _dec = (go._internal.crypto.cipher.Cipher_newcbcdecrypter.newCBCDecrypter(_block, _iv) : go._internal.crypto.cipher.Cipher_blockmode.BlockMode);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L161"
        _dec.cryptBlocks(_data, (@:checkr _b ?? throw "null pointer dereference").bytes);
        var _dlen = (_data.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L170"
        if (((_dlen == (0 : go.GoInt)) || ((_dlen % (@:checkr _ciph ?? throw "null pointer dereference")._blockSize : go.GoInt) != (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L171"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid padding" : go.GoString)) };
        };
        var _last = (_data[(_dlen - (1 : go.GoInt) : go.GoInt)] : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L174"
        if ((_dlen < _last : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L175"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.x509.X509_incorrectpassworderror.incorrectPasswordError };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L177"
        if (((_last == (0 : go.GoInt)) || (_last > (@:checkr _ciph ?? throw "null pointer dereference")._blockSize : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L178"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.x509.X509_incorrectpassworderror.incorrectPasswordError };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L180"
        if ((_data.__slice__((_dlen - _last : go.GoInt)) : go.Slice<go.GoUInt8>) != null) for (__1 => _val in (_data.__slice__((_dlen - _last : go.GoInt)) : go.Slice<go.GoUInt8>)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L181"
            if ((_val : go.GoInt) != (_last)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L182"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.x509.X509_incorrectpassworderror.incorrectPasswordError };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L185"
        return { _0 : (_data.__slice__(0, (_dlen - _last : go.GoInt)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
