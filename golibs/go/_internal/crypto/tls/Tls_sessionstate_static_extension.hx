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
@:keep @:allow(go._internal.crypto.tls.Tls.SessionState_asInterface) class SessionState_static_extension {
    @:keep
    @:tdfield
    static public function bytes( _s:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = _s;
        var _b:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L109"
        _b.addUint16((@:checkr _s ?? throw "null pointer dereference")._version);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L110"
        if ((@:checkr _s ?? throw "null pointer dereference")._isClient) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L111"
            _b.addUint8((2 : go.GoUInt8));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L113"
            _b.addUint8((1 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L115"
        _b.addUint16((@:checkr _s ?? throw "null pointer dereference")._cipherSuite);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L116"
        go._internal.crypto.tls.Tls__adduint64._addUint64((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_builderdotbuilder.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_builderdotBuilder })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>), (@:checkr _s ?? throw "null pointer dereference")._createdAt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L117"
        _b.addUint8LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L118"
            _b.addBytes((@:checkr _s ?? throw "null pointer dereference")._secret);
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L120"
        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L121"
            if ((@:checkr _s ?? throw "null pointer dereference").extra != null) for (__3 => _extra in (@:checkr _s ?? throw "null pointer dereference").extra) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L122"
                _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L123"
                    _b.addBytes(_extra);
                });
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L127"
        if ((@:checkr _s ?? throw "null pointer dereference")._extMasterSecret) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L128"
            _b.addUint8((1 : go.GoUInt8));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L130"
            _b.addUint8((0 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L132"
        if ((@:checkr _s ?? throw "null pointer dereference").earlyData) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L133"
            _b.addUint8((1 : go.GoUInt8));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L135"
            _b.addUint8((0 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L137"
        go._internal.crypto.tls.Tls__marshalcertificate._marshalCertificate((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_builderdotbuilder.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_builderdotBuilder })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>), ({ certificate : go._internal.crypto.tls.Tls__certificatestobytesslice._certificatesToBytesSlice((@:checkr _s ?? throw "null pointer dereference")._peerCertificates), oCSPStaple : (@:checkr _s ?? throw "null pointer dereference")._ocspResponse, signedCertificateTimestamps : (@:checkr _s ?? throw "null pointer dereference")._scts } : go._internal.crypto.tls.Tls_certificate.Certificate));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L142"
        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L143"
            if ((@:checkr _s ?? throw "null pointer dereference")._verifiedChains != null) for (__3 => _chain in (@:checkr _s ?? throw "null pointer dereference")._verifiedChains) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L144"
                _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L146"
                    if ((_chain.length) == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L147"
                        _b.setError(go._internal.errors.Errors_new_.new_(("tls: internal error: empty verified chain" : go.GoString)));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L148"
                        return;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L150"
                    if ((_chain.__slice__((1 : go.GoInt)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>) != null) for (__4 => _cert in (_chain.__slice__((1 : go.GoInt)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L151"
                        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L152"
                            _b.addBytes((@:checkr _cert ?? throw "null pointer dereference").raw);
                        });
                    };
                });
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L158"
        if ((@:checkr _s ?? throw "null pointer dereference").earlyData) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L159"
            _b.addUint8LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L160"
                _b.addBytes(((@:checkr _s ?? throw "null pointer dereference")._alpnProtocol : go.Slice<go.GoUInt8>));
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L163"
        if ((@:checkr _s ?? throw "null pointer dereference")._isClient) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L164"
            if (((@:checkr _s ?? throw "null pointer dereference")._version >= (772 : go.GoUInt16) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L165"
                go._internal.crypto.tls.Tls__adduint64._addUint64((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_builderdotbuilder.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_builderdotBuilder })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>), (@:checkr _s ?? throw "null pointer dereference")._useBy);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L166"
                _b.addUint32((@:checkr _s ?? throw "null pointer dereference")._ageAdd);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L169"
        return _b.bytes();
    }
}
