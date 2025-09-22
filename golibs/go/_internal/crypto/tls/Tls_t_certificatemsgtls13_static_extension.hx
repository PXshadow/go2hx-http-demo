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
@:keep @:allow(go._internal.crypto.tls.Tls.T_certificateMsgTLS13_asInterface) class T_certificateMsgTLS13_static_extension {
    @:keep
    @:tdfield
    static public function _unmarshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>, _data:go.Slice<go.GoUInt8>):Bool {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13> = _m;
        {
            var __tmp__ = ({ _raw : _data } : go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13);
            var x = (_m : go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13);
            x._raw = __tmp__?._raw;
            x._certificate = __tmp__?._certificate;
            x._ocspStapling = __tmp__?._ocspStapling;
            x._scts = __tmp__?._scts;
        };
        var _s = (_data : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        var _context:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1429"
        if (((((!_s.skip((4 : go.GoInt)) || !_s.readUint8LengthPrefixed((go.Go.setRef(_context, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) : Bool) || !_context.empty() : Bool) || !go._internal.crypto.tls.Tls__unmarshalcertificate._unmarshalCertificate((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._certificate, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>)) : Bool) || !_s.empty() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1433"
            return false;
        };
        (@:checkr _m ?? throw "null pointer dereference")._scts = (@:checkr _m ?? throw "null pointer dereference")._certificate.signedCertificateTimestamps != null;
        (@:checkr _m ?? throw "null pointer dereference")._ocspStapling = (@:checkr _m ?? throw "null pointer dereference")._certificate.oCSPStaple != null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1439"
        return true;
    }
    @:keep
    @:tdfield
    static public function _marshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1363"
        if ((@:checkr _m ?? throw "null pointer dereference")._raw != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1364"
            return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
        };
        var _b:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1368"
        _b.addUint8((11 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1369"
        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1370"
            _b.addUint8((0 : go.GoUInt8));
            var _certificate = ((@:checkr _m ?? throw "null pointer dereference")._certificate?.__copy__() : go._internal.crypto.tls.Tls_certificate.Certificate);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1373"
            if (!(@:checkr _m ?? throw "null pointer dereference")._ocspStapling) {
                _certificate.oCSPStaple = (null : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1376"
            if (!(@:checkr _m ?? throw "null pointer dereference")._scts) {
                _certificate.signedCertificateTimestamps = (null : go.Slice<go.Slice<go.GoUInt8>>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1379"
            go._internal.crypto.tls.Tls__marshalcertificate._marshalCertificate(_b, _certificate?.__copy__());
        });
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = _b.bytes();
            (@:checkr _m ?? throw "null pointer dereference")._raw = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1384"
        return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : _err };
    }
}
