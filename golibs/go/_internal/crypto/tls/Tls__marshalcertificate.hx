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
function _marshalCertificate(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _certificate:go._internal.crypto.tls.Tls_certificate.Certificate):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1388"
        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1389"
            if (_certificate.certificate != null) for (_i => _cert in _certificate.certificate) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1390"
                _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1391"
                    _b.addBytes(_cert);
                });
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1393"
                _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1394"
                    if ((_i > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1396"
                        return;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1398"
                    if (_certificate.oCSPStaple != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1399"
                        _b.addUint16((5 : go.GoUInt16));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1400"
                        _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1401"
                            _b.addUint8((1 : go.GoUInt8));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1402"
                            _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1403"
                                _b.addBytes(_certificate.oCSPStaple);
                            });
                        });
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1407"
                    if (_certificate.signedCertificateTimestamps != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1408"
                        _b.addUint16((18 : go.GoUInt16));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1409"
                        _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1410"
                            _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1411"
                                if (_certificate.signedCertificateTimestamps != null) for (__3 => _sct in _certificate.signedCertificateTimestamps) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1412"
                                    _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1413"
                                        _b.addBytes(_sct);
                                    });
                                };
                            });
                        });
                    };
                });
            };
        });
    }
