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
@:keep @:allow(go._internal.crypto.tls.Tls.T_certificateRequestMsgTLS13_asInterface) class T_certificateRequestMsgTLS13_static_extension {
    @:keep
    @:tdfield
    static public function _unmarshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13>, _data:go.Slice<go.GoUInt8>):Bool {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13> = _m;
        {
            var __tmp__ = ({ _raw : _data } : go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13);
            var x = (_m : go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13);
            x._raw = __tmp__?._raw;
            x._ocspStapling = __tmp__?._ocspStapling;
            x._scts = __tmp__?._scts;
            x._supportedSignatureAlgorithms = __tmp__?._supportedSignatureAlgorithms;
            x._supportedSignatureAlgorithmsCert = __tmp__?._supportedSignatureAlgorithmsCert;
            x._certificateAuthorities = __tmp__?._certificateAuthorities;
        };
        var _s = (_data : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        var _context:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_), _extensions:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1207"
        if (((((!_s.skip((4 : go.GoInt)) || !_s.readUint8LengthPrefixed((go.Go.setRef(_context, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) : Bool) || !_context.empty() : Bool) || !_s.readUint16LengthPrefixed((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) : Bool) || !_s.empty() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1211"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1214"
        while (!_extensions.empty()) {
            var _extension:go.GoUInt16 = (0 : go.GoUInt16), _extension__pointer__ = go.Go.pointer(_extension);
            var _extData:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1217"
            if ((!_extensions.readUint16(_extension__pointer__) || !_extensions.readUint16LengthPrefixed((go.Go.setRef(_extData, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1219"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1222"
            {
                final __value__ = _extension;
                if (__value__ == ((5 : go.GoUInt16))) {
                    (@:checkr _m ?? throw "null pointer dereference")._ocspStapling = true;
                } else if (__value__ == ((18 : go.GoUInt16))) {
                    (@:checkr _m ?? throw "null pointer dereference")._scts = true;
                } else if (__value__ == ((13 : go.GoUInt16))) {
                    var _sigAndAlgs:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1229"
                    if ((!_extData.readUint16LengthPrefixed((go.Go.setRef(_sigAndAlgs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || _sigAndAlgs.empty() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1230"
                        return false;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1232"
                    while (!_sigAndAlgs.empty()) {
                        var _sigAndAlg:go.GoUInt16 = (0 : go.GoUInt16), _sigAndAlg__pointer__ = go.Go.pointer(_sigAndAlg);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1234"
                        if (!_sigAndAlgs.readUint16(_sigAndAlg__pointer__)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1235"
                            return false;
                        };
                        (@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms = ((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms.__append__((_sigAndAlg : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                    };
                } else if (__value__ == ((50 : go.GoUInt16))) {
                    var _sigAndAlgs:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1242"
                    if ((!_extData.readUint16LengthPrefixed((go.Go.setRef(_sigAndAlgs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || _sigAndAlgs.empty() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1243"
                        return false;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1245"
                    while (!_sigAndAlgs.empty()) {
                        var _sigAndAlg:go.GoUInt16 = (0 : go.GoUInt16), _sigAndAlg__pointer__ = go.Go.pointer(_sigAndAlg);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1247"
                        if (!_sigAndAlgs.readUint16(_sigAndAlg__pointer__)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1248"
                            return false;
                        };
                        (@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert = ((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert.__append__((_sigAndAlg : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                    };
                } else if (__value__ == ((47 : go.GoUInt16))) {
                    var _auths:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1255"
                    if ((!_extData.readUint16LengthPrefixed((go.Go.setRef(_auths, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || _auths.empty() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1256"
                        return false;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1258"
                    while (!_auths.empty()) {
                        var _ca:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1260"
                        if ((!go._internal.crypto.tls.Tls__readuint16lengthprefixed._readUint16LengthPrefixed((go.Go.setRef(_auths, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef(_ca, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>)) || (_ca.length == (0 : go.GoInt)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1261"
                            return false;
                        };
                        (@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities = ((@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities.__append__(_ca) : go.Slice<go.Slice<go.GoUInt8>>);
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1267"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1270"
            if (!_extData.empty()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1271"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1275"
        return true;
    }
    @:keep
    @:tdfield
    static public function _marshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1137"
        if ((@:checkr _m ?? throw "null pointer dereference")._raw != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1138"
            return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
        };
        var _b:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1142"
        _b.addUint8((13 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1143"
        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1146"
            _b.addUint8((0 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1148"
            _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1149"
                if ((@:checkr _m ?? throw "null pointer dereference")._ocspStapling) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1150"
                    _b.addUint16((5 : go.GoUInt16));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1151"
                    _b.addUint16((0 : go.GoUInt16));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1153"
                if ((@:checkr _m ?? throw "null pointer dereference")._scts) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1159"
                    _b.addUint16((18 : go.GoUInt16));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1160"
                    _b.addUint16((0 : go.GoUInt16));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1162"
                if ((((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1163"
                    _b.addUint16((13 : go.GoUInt16));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1164"
                    _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1165"
                        _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1166"
                            if ((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms != null) for (__3 => _sigAlgo in (@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1167"
                                _b.addUint16((_sigAlgo : go.GoUInt16));
                            };
                        });
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1172"
                if ((((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1173"
                    _b.addUint16((50 : go.GoUInt16));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1174"
                    _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1175"
                        _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1176"
                            if ((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert != null) for (__3 => _sigAlgo in (@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1177"
                                _b.addUint16((_sigAlgo : go.GoUInt16));
                            };
                        });
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1182"
                if ((((@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1183"
                    _b.addUint16((47 : go.GoUInt16));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1184"
                    _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1185"
                        _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1186"
                            if ((@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities != null) for (__3 => _ca in (@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1187"
                                _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1188"
                                    _b.addBytes(_ca);
                                });
                            };
                        });
                    });
                };
            });
        });
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = _b.bytes();
            (@:checkr _m ?? throw "null pointer dereference")._raw = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1199"
        return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : _err };
    }
}
