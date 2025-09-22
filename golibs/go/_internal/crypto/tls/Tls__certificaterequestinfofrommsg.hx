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
function _certificateRequestInfoFromMsg(_ctx:go._internal.context.Context_context.Context, _vers:go.GoUInt16, _certReq:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg>):go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo> {
        var _cri = (go.Go.setRef(({ acceptableCAs : (@:checkr _certReq ?? throw "null pointer dereference")._certificateAuthorities, version : _vers, _ctx : _ctx } : go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificaterequestinfodotcertificaterequestinfo.__type__godot_internaldotcryptodottlsdotTls_certificaterequestinfodotCertificateRequestInfo })) : go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo>);
        var _rsaAvail:Bool = false, _ecAvail:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1038"
        if ((@:checkr _certReq ?? throw "null pointer dereference")._certificateTypes != null) for (__3 => _certType in (@:checkr _certReq ?? throw "null pointer dereference")._certificateTypes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1039"
            {
                final __value__ = _certType;
                if (__value__ == ((1 : go.GoUInt8))) {
                    _rsaAvail = true;
                } else if (__value__ == ((64 : go.GoUInt8))) {
                    _ecAvail = true;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1047"
        if (!(@:checkr _certReq ?? throw "null pointer dereference")._hasSignatureAlgorithm) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1053"
            if ((_rsaAvail && _ecAvail : Bool)) {
                (@:checkr _cri ?? throw "null pointer dereference").signatureSchemes = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(7, 7, ...[(1027 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1283 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1539 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1025 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1281 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1537 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (513 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
            } else if (_rsaAvail) {
                (@:checkr _cri ?? throw "null pointer dereference").signatureSchemes = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(4, 4, ...[(1025 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1281 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1537 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (513 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
            } else if (_ecAvail) {
                (@:checkr _cri ?? throw "null pointer dereference").signatureSchemes = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(3, 3, ...[(1027 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1283 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1539 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1068"
            return _cri;
        };
        (@:checkr _cri ?? throw "null pointer dereference").signatureSchemes = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>((0 : go.GoInt).toBasic(), ((@:checkr _certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms.length)).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1074"
        if ((@:checkr _certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms != null) for (__4 => _sigScheme in (@:checkr _certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms) {
            var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme(_sigScheme), _sigType:go.GoUInt8 = __tmp__._0, __5:go._internal.crypto.Crypto_hash.Hash = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1076"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1077"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1079"
            {
                final __value__ = _sigType;
                if (__value__ == ((227 : go.GoUInt8)) || __value__ == ((228 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1081"
                    if (_ecAvail) {
                        (@:checkr _cri ?? throw "null pointer dereference").signatureSchemes = ((@:checkr _cri ?? throw "null pointer dereference").signatureSchemes.__append__(_sigScheme) : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                    };
                } else if (__value__ == ((226 : go.GoUInt8)) || __value__ == ((225 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1085"
                    if (_rsaAvail) {
                        (@:checkr _cri ?? throw "null pointer dereference").signatureSchemes = ((@:checkr _cri ?? throw "null pointer dereference").signatureSchemes.__append__(_sigScheme) : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1091"
        return _cri;
    }
