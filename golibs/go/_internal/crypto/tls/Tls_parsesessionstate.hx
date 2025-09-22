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
function parseSessionState(_data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Error; } {
        var _ss = (go.Go.setRef((new go._internal.crypto.tls.Tls_sessionstate.SessionState() : go._internal.crypto.tls.Tls_sessionstate.SessionState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_sessionstatedotsessionstate.__type__godot_internaldotcryptodottlsdotTls_sessionstatedotSessionState })) : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>);
        var _s = (_data : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        var _typ:go.GoUInt8 = (0 : go.GoUInt8), _extMasterSecret:go.GoUInt8 = (0 : go.GoUInt8), _earlyData:go.GoUInt8 = (0 : go.GoUInt8), _earlyData__pointer__ = go.Go.pointer(_earlyData), _extMasterSecret__pointer__ = go.Go.pointer(_extMasterSecret), _typ__pointer__ = go.Go.pointer(_typ);
        var _cert:go._internal.crypto.tls.Tls_certificate.Certificate = ({} : go._internal.crypto.tls.Tls_certificate.Certificate);
        var _extra:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L187"
        if (((((((((((!_s.readUint16(go.Go.pointer((@:checkr _ss ?? throw "null pointer dereference")._version)) || !_s.readUint8(_typ__pointer__) : Bool) || (((_typ != (1 : go.GoUInt8)) && (_typ != (2 : go.GoUInt8)) : Bool)) : Bool) || !_s.readUint16(go.Go.pointer((@:checkr _ss ?? throw "null pointer dereference")._cipherSuite)) : Bool) || !go._internal.crypto.tls.Tls__readuint64._readUint64((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), go.Go.pointer((@:checkr _ss ?? throw "null pointer dereference")._createdAt)) : Bool) || !go._internal.crypto.tls.Tls__readuint8lengthprefixed._readUint8LengthPrefixed((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef((@:checkr _ss ?? throw "null pointer dereference")._secret, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>)) : Bool) || !_s.readUint24LengthPrefixed((go.Go.setRef(_extra, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) : Bool) || !_s.readUint8(_extMasterSecret__pointer__) : Bool) || !_s.readUint8(_earlyData__pointer__) : Bool) || ((@:checkr _ss ?? throw "null pointer dereference")._secret.length) == ((0 : go.GoInt)) : Bool) || !go._internal.crypto.tls.Tls__unmarshalcertificate._unmarshalCertificate((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef(_cert, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L198"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L200"
        while (!_extra.empty()) {
            var _e:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L202"
            if (!go._internal.crypto.tls.Tls__readuint24lengthprefixed._readUint24LengthPrefixed((go.Go.setRef(_extra, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef(_e, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L203"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
            };
            (@:checkr _ss ?? throw "null pointer dereference").extra = ((@:checkr _ss ?? throw "null pointer dereference").extra.__append__(_e) : go.Slice<go.Slice<go.GoUInt8>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L207"
        {
            final __value__ = _extMasterSecret;
            if (__value__ == ((0 : go.GoUInt8))) {
                (@:checkr _ss ?? throw "null pointer dereference")._extMasterSecret = false;
            } else if (__value__ == ((1 : go.GoUInt8))) {
                (@:checkr _ss ?? throw "null pointer dereference")._extMasterSecret = true;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L213"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L215"
        {
            final __value__ = _earlyData;
            if (__value__ == ((0 : go.GoUInt8))) {
                (@:checkr _ss ?? throw "null pointer dereference").earlyData = false;
            } else if (__value__ == ((1 : go.GoUInt8))) {
                (@:checkr _ss ?? throw "null pointer dereference").earlyData = true;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L221"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L223"
        if (_cert.certificate != null) for (__3 => _cert in _cert.certificate) {
            var __tmp__ = go._internal.crypto.tls.Tls__globalcertcache._globalCertCache._newCert(_cert), _c:go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L225"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L226"
                return { _0 : null, _1 : _err };
            };
            (@:checkr _ss ?? throw "null pointer dereference")._activeCertHandles = ((@:checkr _ss ?? throw "null pointer dereference")._activeCertHandles.__append__(_c) : go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>>);
            (@:checkr _ss ?? throw "null pointer dereference")._peerCertificates = ((@:checkr _ss ?? throw "null pointer dereference")._peerCertificates.__append__((@:checkr _c ?? throw "null pointer dereference")._cert) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        };
        (@:checkr _ss ?? throw "null pointer dereference")._ocspResponse = _cert.oCSPStaple;
        (@:checkr _ss ?? throw "null pointer dereference")._scts = _cert.signedCertificateTimestamps;
        var _chainList:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L234"
        if (!_s.readUint24LengthPrefixed((go.Go.setRef(_chainList, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L235"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L237"
        while (!_chainList.empty()) {
            var _certList:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L239"
            if (!_chainList.readUint24LengthPrefixed((go.Go.setRef(_certList, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L240"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
            };
            var _chain:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> = (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L243"
            if (((@:checkr _ss ?? throw "null pointer dereference")._peerCertificates.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L244"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
            };
            _chain = (_chain.__append__((@:checkr _ss ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)]) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L247"
            while (!_certList.empty()) {
                var _cert:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L249"
                if (!go._internal.crypto.tls.Tls__readuint24lengthprefixed._readUint24LengthPrefixed((go.Go.setRef(_certList, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef(_cert, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L250"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
                };
                var __tmp__ = go._internal.crypto.tls.Tls__globalcertcache._globalCertCache._newCert(_cert), _c:go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L253"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L254"
                    return { _0 : null, _1 : _err };
                };
                (@:checkr _ss ?? throw "null pointer dereference")._activeCertHandles = ((@:checkr _ss ?? throw "null pointer dereference")._activeCertHandles.__append__(_c) : go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>>);
                _chain = (_chain.__append__((@:checkr _c ?? throw "null pointer dereference")._cert) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
            };
            (@:checkr _ss ?? throw "null pointer dereference")._verifiedChains = ((@:checkr _ss ?? throw "null pointer dereference")._verifiedChains.__append__(_chain) : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L261"
        if ((@:checkr _ss ?? throw "null pointer dereference").earlyData) {
            var _alpn:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L263"
            if (!go._internal.crypto.tls.Tls__readuint8lengthprefixed._readUint8LengthPrefixed((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef(_alpn, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L264"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
            };
            (@:checkr _ss ?? throw "null pointer dereference")._alpnProtocol = (_alpn : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L268"
        {
            var _isClient = (_typ == ((2 : go.GoUInt8)) : Bool);
            if (!_isClient) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L269"
                if (!_s.empty()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L270"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L272"
                return { _0 : _ss, _1 : (null : go.Error) };
            };
        };
        (@:checkr _ss ?? throw "null pointer dereference")._isClient = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L275"
        if (((@:checkr _ss ?? throw "null pointer dereference")._peerCertificates.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L276"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: no server certificates in client session" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L278"
        if (((@:checkr _ss ?? throw "null pointer dereference")._version < (772 : go.GoUInt16) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L279"
            if (!_s.empty()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L280"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L282"
            return { _0 : _ss, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L284"
        if (((!_s.readUint64(go.Go.pointer((@:checkr _ss ?? throw "null pointer dereference")._useBy)) || !_s.readUint32(go.Go.pointer((@:checkr _ss ?? throw "null pointer dereference")._ageAdd)) : Bool) || !_s.empty() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L285"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: invalid session encoding" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L287"
        return { _0 : _ss, _1 : (null : go.Error) };
    }
