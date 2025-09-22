package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
@:keep @:allow(go._internal.crypto.tls.Tls.T_certificateVerifyMsg_asInterface) class T_certificateVerifyMsg_static_extension {
    @:keep
    @:tdfield
    static public function _unmarshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>, _data:go.Slice<go.GoUInt8>):Bool {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg> = _m;
        (@:checkr _m ?? throw "null pointer dereference")._raw = _data;
        var _s = (_data : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1819"
        if (!_s.skip((4 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1820"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1822"
        if ((@:checkr _m ?? throw "null pointer dereference")._hasSignatureAlgorithm) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1823"
            if (!_s.readUint16(new go.Pointer<go.GoUInt16>(() -> (go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._signatureAlgorithm).value : go.GoUInt16), v -> (go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._signatureAlgorithm).value = (v : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) : go.GoUInt16)))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1824"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1827"
        return (go._internal.crypto.tls.Tls__readuint16lengthprefixed._readUint16LengthPrefixed((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._signature, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>)) && _s.empty() : Bool);
    }
    @:keep
    @:tdfield
    static public function _marshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1795"
        if ((@:checkr _m ?? throw "null pointer dereference")._raw != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1796"
            return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
        };
        var _b:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1800"
        _b.addUint8((15 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1801"
        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1802"
            if ((@:checkr _m ?? throw "null pointer dereference")._hasSignatureAlgorithm) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1803"
                _b.addUint16(((@:checkr _m ?? throw "null pointer dereference")._signatureAlgorithm : go.GoUInt16));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1805"
            _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1806"
                _b.addBytes((@:checkr _m ?? throw "null pointer dereference")._signature);
            });
        });
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = _b.bytes();
            (@:checkr _m ?? throw "null pointer dereference")._raw = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1812"
        return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : _err };
    }
}
