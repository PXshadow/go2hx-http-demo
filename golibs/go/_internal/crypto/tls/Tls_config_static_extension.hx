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
@:keep @:allow(go._internal.crypto.tls.Tls.Config_asInterface) class Config_static_extension {
    @:keep
    @:tdfield
    static public function _decryptTicket( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _encrypted:go.Slice<go.GoUInt8>, _ticketKeys:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L365"
        if (((_encrypted.length) < (48 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L366"
            return (null : go.Slice<go.GoUInt8>);
        };
        var _iv = (_encrypted.__slice__(0, (16 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _ciphertext = (_encrypted.__slice__((16 : go.GoInt), ((_encrypted.length) - (32 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _authenticated = (_encrypted.__slice__(0, ((_encrypted.length) - (32 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _macBytes = (_encrypted.__slice__(((_encrypted.length) - (32 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L374"
        if (_ticketKeys != null) for (__3 => _key in _ticketKeys) {
            var _mac = (go._internal.crypto.hmac.Hmac_new_.new_(go._internal.crypto.sha256.Sha256_new_.new_, (_key._hmacKey.__slice__(0) : go.Slice<go.GoUInt8>)) : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L376"
            _mac.write(_authenticated);
            var _expected = _mac.sum((null : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L379"
            if (go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_macBytes, _expected) != ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L380"
                continue;
            };
            var __tmp__ = go._internal.crypto.aes.Aes_newcipher.newCipher((_key._aesKey.__slice__(0) : go.Slice<go.GoUInt8>)), _block:go._internal.crypto.cipher.Cipher_block.Block = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L384"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L385"
                return (null : go.Slice<go.GoUInt8>);
            };
            var _plaintext = (new go.Slice<go.GoUInt8>((_ciphertext.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L388"
            go._internal.crypto.cipher.Cipher_newctr.newCTR(_block, _iv).xORKeyStream(_plaintext, _ciphertext);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L390"
            return _plaintext;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L393"
        return (null : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function decryptTicket( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _identity:go.Slice<go.GoUInt8>, _cs:go._internal.crypto.tls.Tls_connectionstate.ConnectionState):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var _ticketKeys = _c._ticketKeys(null);
        var _stateBytes = _c._decryptTicket(_identity, _ticketKeys);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L354"
        if (_stateBytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L355"
            return { _0 : null, _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.crypto.tls.Tls_parsesessionstate.parseSessionState(_stateBytes), _s:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L358"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L359"
            return { _0 : null, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L361"
        return { _0 : _s, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _encryptTicket( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _state:go.Slice<go.GoUInt8>, _ticketKeys:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L320"
        if ((_ticketKeys.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L321"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("tls: internal error: session ticket keys unavailable" : go.GoString)) };
        };
        var _encrypted = (new go.Slice<go.GoUInt8>((((16 : go.GoInt) + (_state.length) : go.GoInt) + (32 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _iv = (_encrypted.__slice__(0, (16 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _ciphertext = (_encrypted.__slice__((16 : go.GoInt), ((_encrypted.length) - (32 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _authenticated = (_encrypted.__slice__(0, ((_encrypted.length) - (32 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _macBytes = (_encrypted.__slice__(((_encrypted.length) - (32 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L330"
        {
            var __tmp__ = go._internal.io.Io_readfull.readFull(_c._rand(), _iv), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L331"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
        };
        var _key = (_ticketKeys[(0 : go.GoInt)] : go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey);
        var __tmp__ = go._internal.crypto.aes.Aes_newcipher.newCipher((_key._aesKey.__slice__(0) : go.Slice<go.GoUInt8>)), _block:go._internal.crypto.cipher.Cipher_block.Block = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L335"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L336"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("tls: failed to create cipher while encrypting ticket: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L338"
        go._internal.crypto.cipher.Cipher_newctr.newCTR(_block, _iv).xORKeyStream(_ciphertext, _state);
        var _mac = (go._internal.crypto.hmac.Hmac_new_.new_(go._internal.crypto.sha256.Sha256_new_.new_, (_key._hmacKey.__slice__(0) : go.Slice<go.GoUInt8>)) : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L341"
        _mac.write(_authenticated);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L342"
        _mac.sum((_macBytes.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L344"
        return { _0 : _encrypted, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function encryptTicket( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _cs:go._internal.crypto.tls.Tls_connectionstate.ConnectionState, _ss:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var _ticketKeys = _c._ticketKeys(null);
        var __tmp__ = _ss.bytes(), _stateBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L313"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L314"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L316"
        return _c._encryptTicket(_stateBytes, _ticketKeys);
    }
    @:keep
    @:tdfield
    static public function _writeKeyLog( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _label:go.GoString, _clientRandom:go.Slice<go.GoUInt8>, _secret:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1384"
        if ((@:checkr _c ?? throw "null pointer dereference").keyLogWriter == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1385"
            return (null : go.Error);
        };
        var _logLine = go._internal.fmt.Fmt_appendf.appendf((null : go.Slice<go.GoUInt8>), ("%s %x %x\n" : go.GoString), new go.AnyInterface(_label, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_clientRandom, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))), new go.AnyInterface(_secret, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1390"
        go._internal.crypto.tls.Tls__writermutex._writerMutex.lock();
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference").keyLogWriter.write(_logLine), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1392"
        go._internal.crypto.tls.Tls__writermutex._writerMutex.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1394"
        return _err;
    }
    @:keep
    @:tdfield
    static public function buildNameToCertificate( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        (@:checkr _c ?? throw "null pointer dereference").nameToCertificate = (({
            final x = new go.GoMap.GoStringMap<go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>>();
            x.__defaultValue__ = () -> (null : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>>) : go.GoMap<go.GoString, go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1358"
        if ((@:checkr _c ?? throw "null pointer dereference").certificates != null) for (_i => _ in (@:checkr _c ?? throw "null pointer dereference").certificates) {
            var _cert = (go.Go.setRef((@:checkr _c ?? throw "null pointer dereference").certificates[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>);
            var __tmp__ = _cert._leaf(), _x509Cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1361"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1362"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1366"
            if ((((@:checkr _x509Cert ?? throw "null pointer dereference").subject.commonName != (go.Go.str() : go.GoString)) && ((@:checkr _x509Cert ?? throw "null pointer dereference").dNSNames.length == (0 : go.GoInt)) : Bool)) {
                (@:checkr _c ?? throw "null pointer dereference").nameToCertificate[(@:checkr _x509Cert ?? throw "null pointer dereference").subject.commonName] = _cert;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1369"
            if ((@:checkr _x509Cert ?? throw "null pointer dereference").dNSNames != null) for (__3 => _san in (@:checkr _x509Cert ?? throw "null pointer dereference").dNSNames) {
                (@:checkr _c ?? throw "null pointer dereference").nameToCertificate[_san] = _cert;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _getCertificate( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1114"
        if ((((@:checkr _c ?? throw "null pointer dereference").getCertificate != null) && ((((@:checkr _c ?? throw "null pointer dereference").certificates.length == (0 : go.GoInt)) || (((@:checkr _clientHello ?? throw "null pointer dereference").serverName.length) > (0 : go.GoInt) : Bool) : Bool)) : Bool)) {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference").getCertificate(_clientHello), _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1117"
            if ((({
                final value = _cert;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) || (_err != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1118"
                return { _0 : _cert, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1122"
        if (((@:checkr _c ?? throw "null pointer dereference").certificates.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1123"
            return { _0 : null, _1 : go._internal.crypto.tls.Tls__errnocertificates._errNoCertificates };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1126"
        if (((@:checkr _c ?? throw "null pointer dereference").certificates.length) == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1128"
            return { _0 : (go.Go.setRef((@:checkr _c ?? throw "null pointer dereference").certificates[(0 : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1131"
        if ((@:checkr _c ?? throw "null pointer dereference").nameToCertificate != null) {
            var _name = (go._internal.strings.Strings_tolower.toLower((@:checkr _clientHello ?? throw "null pointer dereference").serverName?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1133"
            {
                var __tmp__ = ((@:checkr _c ?? throw "null pointer dereference").nameToCertificate != null && (@:checkr _c ?? throw "null pointer dereference").nameToCertificate.__exists__(_name?.__copy__()) ? { _0 : (@:checkr _c ?? throw "null pointer dereference").nameToCertificate[_name?.__copy__()], _1 : true } : { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>), _1 : false }), _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1134"
                    return { _0 : _cert, _1 : (null : go.Error) };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1136"
            if (((_name.length) > (0 : go.GoInt) : Bool)) {
                var _labels = go._internal.strings.Strings_split.split(_name?.__copy__(), ("." : go.GoString));
                _labels[(0 : go.GoInt)] = ("*" : go.GoString);
                var _wildcardName = (go._internal.strings.Strings_join.join(_labels, ("." : go.GoString))?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1140"
                {
                    var __tmp__ = ((@:checkr _c ?? throw "null pointer dereference").nameToCertificate != null && (@:checkr _c ?? throw "null pointer dereference").nameToCertificate.__exists__(_wildcardName?.__copy__()) ? { _0 : (@:checkr _c ?? throw "null pointer dereference").nameToCertificate[_wildcardName?.__copy__()], _1 : true } : { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>), _1 : false }), _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate> = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1141"
                        return { _0 : _cert, _1 : (null : go.Error) };
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1146"
        if ((@:checkr _c ?? throw "null pointer dereference").certificates != null) for (__3 => _cert in (@:checkr _c ?? throw "null pointer dereference").certificates) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1147"
            {
                var _err = (_clientHello.supportsCertificate((go.Go.setRef(_cert, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>)) : go.Error);
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1148"
                    return { _0 : (go.Go.setRef(_cert, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>), _1 : (null : go.Error) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1153"
        return { _0 : (go.Go.setRef((@:checkr _c ?? throw "null pointer dereference").certificates[(0 : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _mutualVersion( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _isClient:Bool, _peerVersions:go.Slice<go.GoUInt16>):{ var _0 : go.GoUInt16; var _1 : Bool; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var _supportedVersions = _c._supportedVersions(_isClient);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1099"
        if (_peerVersions != null) for (__3 => _peerVersion in _peerVersions) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1100"
            if (_supportedVersions != null) for (__4 => _v in _supportedVersions) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1101"
                if (_v == (_peerVersion)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1102"
                    return { _0 : _v, _1 : true };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1106"
        return { _0 : (0 : go.GoUInt16), _1 : false };
    }
    @:keep
    @:tdfield
    static public function _supportsCurve( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _curve:go._internal.crypto.tls.Tls_curveid.CurveID):Bool {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1087"
        if (_c._curvePreferences() != null) for (__3 => _cc in _c._curvePreferences()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1088"
            if (_cc == (_curve)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1089"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1092"
        return false;
    }
    @:keep
    @:tdfield
    static public function _curvePreferences( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>):go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1077"
        if (go._internal.crypto.tls.Tls__needfips._needFIPS()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1078"
            return go._internal.crypto.tls.Tls__fipscurvepreferences._fipsCurvePreferences(_c);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1080"
        if ((({
            final value = _c;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _c ?? throw "null pointer dereference").curvePreferences.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1081"
            return go._internal.crypto.tls.Tls__defaultcurvepreferences._defaultCurvePreferences;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1083"
        return (@:checkr _c ?? throw "null pointer dereference").curvePreferences;
    }
    @:keep
    @:tdfield
    static public function _maxSupportedVersion( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _isClient:Bool):go.GoUInt16 {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var _supportedVersions = _c._supportedVersions(_isClient);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1054"
        if ((_supportedVersions.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1055"
            return (0 : go.GoUInt16);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1057"
        return _supportedVersions[(0 : go.GoInt)];
    }
    @:keep
    @:tdfield
    static public function _supportedVersions( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _isClient:Bool):go.Slice<go.GoUInt16> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var _versions = (new go.Slice<go.GoUInt16>((0 : go.GoInt).toBasic(), (go._internal.crypto.tls.Tls__supportedversions._supportedVersions.length)).__setNumber32__() : go.Slice<go.GoUInt16>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1033"
        if (go._internal.crypto.tls.Tls__supportedversions._supportedVersions != null) for (__3 => _v in go._internal.crypto.tls.Tls__supportedversions._supportedVersions) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1034"
            if ((go._internal.crypto.tls.Tls__needfips._needFIPS() && (((_v < go._internal.crypto.tls.Tls__fipsminversion._fipsMinVersion(_c) : Bool) || (_v > go._internal.crypto.tls.Tls__fipsmaxversion._fipsMaxVersion(_c) : Bool) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1035"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1037"
            if (((((({
                final value = _c;
                (value == null || (value : Dynamic).__nil__);
            }) || ((@:checkr _c ?? throw "null pointer dereference").minVersion == (0 : go.GoUInt16)) : Bool)) && _isClient : Bool) && (_v < (771 : go.GoUInt16) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1039"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1041"
            if (((({
                final value = _c;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (@:checkr _c ?? throw "null pointer dereference").minVersion != ((0 : go.GoUInt16)) : Bool) && (_v < (@:checkr _c ?? throw "null pointer dereference").minVersion : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1042"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1044"
            if (((({
                final value = _c;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (@:checkr _c ?? throw "null pointer dereference").maxVersion != ((0 : go.GoUInt16)) : Bool) && (_v > (@:checkr _c ?? throw "null pointer dereference").maxVersion : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1045"
                continue;
            };
            _versions = (_versions.__append__(_v) : go.Slice<go.GoUInt16>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1049"
        return _versions;
    }
    @:keep
    @:tdfield
    static public function _cipherSuites( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>):go.Slice<go.GoUInt16> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1010"
        if (go._internal.crypto.tls.Tls__needfips._needFIPS()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1011"
            return go._internal.crypto.tls.Tls__fipsciphersuites._fipsCipherSuites(_c);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1013"
        if ((@:checkr _c ?? throw "null pointer dereference").cipherSuites != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1014"
            return (@:checkr _c ?? throw "null pointer dereference").cipherSuites;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1016"
        return go._internal.crypto.tls.Tls__defaultciphersuites._defaultCipherSuites;
    }
    @:keep
    @:tdfield
    static public function _time( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>):go._internal.time.Time_time.Time {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var _t = ((@:checkr _c ?? throw "null pointer dereference").time : () -> go._internal.time.Time_time.Time);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1003"
        if (_t == null) {
            _t = go._internal.time.Time_now.now;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1006"
        return _t()?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _rand( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>):go._internal.io.Io_reader.Reader {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var _r = ((@:checkr _c ?? throw "null pointer dereference").rand : go._internal.io.Io_reader.Reader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L995"
        if (_r == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L996"
            return go._internal.crypto.rand.Rand_reader.reader;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L998"
        return _r;
    }
    @:keep
    @:tdfield
    static public function setSessionTicketKeys( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _keys:go.Slice<go.GoArray<go.GoUInt8>>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L979"
        if ((_keys.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L980"
            throw new go.AnyInterface(("tls: keys must have at least one key" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _newKeys = (new go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>((_keys.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_keys.length : go.GoInt).toBasic() > 0 ? (_keys.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey)]) : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L984"
        if (_keys != null) for (_i => _bytes in _keys) {
            _newKeys[(_i : go.GoInt)] = _c._ticketKeyFromBytes(_bytes?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L988"
        (@:checkr _c ?? throw "null pointer dereference")._mutex.lock();
        (@:checkr _c ?? throw "null pointer dereference")._sessionTicketKeys = _newKeys;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L990"
        (@:checkr _c ?? throw "null pointer dereference")._mutex.unlock();
    }
    @:keep
    @:tdfield
    static public function _ticketKeys( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _configForClient:go.Ref<go._internal.crypto.tls.Tls_config.Config>):go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L913"
            if (({
                final value = _configForClient;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L914"
                (@:checkr _configForClient ?? throw "null pointer dereference")._mutex.rLock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L915"
                if ((@:checkr _configForClient ?? throw "null pointer dereference").sessionTicketsDisabled) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L916"
                    return (null : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L918"
                _configForClient._initLegacySessionTicketKeyRLocked();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L919"
                if (((@:checkr _configForClient ?? throw "null pointer dereference")._sessionTicketKeys.length) != ((0 : go.GoInt))) {
                    var _ret = (@:checkr _configForClient ?? throw "null pointer dereference")._sessionTicketKeys;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L921"
                    (@:checkr _configForClient ?? throw "null pointer dereference")._mutex.rUnlock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L922"
                    return _ret;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L924"
                (@:checkr _configForClient ?? throw "null pointer dereference")._mutex.rUnlock();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L927"
            (@:checkr _c ?? throw "null pointer dereference")._mutex.rLock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mutex.rUnlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L929"
            if ((@:checkr _c ?? throw "null pointer dereference").sessionTicketsDisabled) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L930"
                {
                    final __ret__:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey> = (null : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L932"
            _c._initLegacySessionTicketKeyRLocked();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L933"
            if (((@:checkr _c ?? throw "null pointer dereference")._sessionTicketKeys.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L934"
                {
                    final __ret__:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey> = (@:checkr _c ?? throw "null pointer dereference")._sessionTicketKeys;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L937"
            if (((((@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys.length) > (0 : go.GoInt) : Bool) && (_c._time().sub((@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys[(0 : go.GoInt)]._created?.__copy__()) < (86400000000000i64 : go._internal.time.Time_duration.Duration) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L938"
                {
                    final __ret__:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey> = (@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L942"
            (@:checkr _c ?? throw "null pointer dereference")._mutex.rUnlock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mutex.rLock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L944"
            (@:checkr _c ?? throw "null pointer dereference")._mutex.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mutex.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L947"
            if ((((@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys.length == (0 : go.GoInt)) || (_c._time().sub((@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys[(0 : go.GoInt)]._created?.__copy__()) >= (86400000000000i64 : go._internal.time.Time_duration.Duration) : Bool) : Bool)) {
                var _newKey:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L949"
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull(_c._rand(), (_newKey.__slice__(0) : go.Slice<go.GoUInt8>)), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L950"
                        throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("unable to generate random session ticket key: %v" : go.GoString), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    };
                };
                var _valid = (new go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>((0 : go.GoInt).toBasic(), (((@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys.length) + (1 : go.GoInt) : go.GoInt), ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > (((@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys.length) + (1 : go.GoInt) : go.GoInt) ? (0 : go.GoInt).toBasic() : (((@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys.length) + (1 : go.GoInt) : go.GoInt) : go.GoInt).toBasic()) ({} : go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey)]) : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
                _valid = (_valid.__append__(_c._ticketKeyFromBytes(_newKey?.__copy__())?.__copy__()) : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L954"
                if ((@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys != null) for (__4 => _k in (@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L956"
                    if ((_c._time().sub(_k._created?.__copy__()) < (604800000000000i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                        _valid = (_valid.__append__(_k?.__copy__()) : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
                    };
                };
                (@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys = _valid;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L962"
            {
                final __ret__:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey> = (@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _initLegacySessionTicketKeyRLocked( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L876"
            if (((new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").sessionTicketKey, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32))) != new go.AnyInterface((new go.GoArray<go.GoUInt8>(32, 32, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32)))) && ((go._internal.bytes.Bytes_hasprefix.hasPrefix(((@:checkr _c ?? throw "null pointer dereference").sessionTicketKey.__slice__(0) : go.Slice<go.GoUInt8>), go._internal.crypto.tls.Tls__deprecatedsessionticketkey._deprecatedSessionTicketKey) || (((@:checkr _c ?? throw "null pointer dereference")._sessionTicketKeys.length) > (0 : go.GoInt) : Bool) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L878"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L882"
            (@:checkr _c ?? throw "null pointer dereference")._mutex.rUnlock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mutex.rLock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L884"
            (@:checkr _c ?? throw "null pointer dereference")._mutex.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mutex.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L886"
            if (new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").sessionTicketKey, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32))) == new go.AnyInterface((new go.GoArray<go.GoUInt8>(32, 32, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32)))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L887"
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull(_c._rand(), ((@:checkr _c ?? throw "null pointer dereference").sessionTicketKey.__slice__(0) : go.Slice<go.GoUInt8>)), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L888"
                        throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("tls: unable to generate random session ticket key: %v" : go.GoString), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L894"
                ((@:checkr _c ?? throw "null pointer dereference").sessionTicketKey.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(go._internal.crypto.tls.Tls__deprecatedsessionticketkey._deprecatedSessionTicketKey);
            } else if ((!go._internal.bytes.Bytes_hasprefix.hasPrefix(((@:checkr _c ?? throw "null pointer dereference").sessionTicketKey.__slice__(0) : go.Slice<go.GoUInt8>), go._internal.crypto.tls.Tls__deprecatedsessionticketkey._deprecatedSessionTicketKey) && ((@:checkr _c ?? throw "null pointer dereference")._sessionTicketKeys.length == (0 : go.GoInt)) : Bool)) {
                (@:checkr _c ?? throw "null pointer dereference")._sessionTicketKeys = (new go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>(1, 1, ...[_c._ticketKeyFromBytes((@:checkr _c ?? throw "null pointer dereference").sessionTicketKey?.__copy__())?.__copy__()].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey)])) : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return;
            };
        };
    }
    @:keep
    @:tdfield
    static public function clone( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>):go.Ref<go._internal.crypto.tls.Tls_config.Config> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L828"
            if (({
                final value = _c;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L829"
                return null;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L831"
            (@:checkr _c ?? throw "null pointer dereference")._mutex.rLock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mutex.rUnlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L833"
            {
                final __ret__:go.Ref<go._internal.crypto.tls.Tls_config.Config> = (go.Go.setRef(({ rand : (@:checkr _c ?? throw "null pointer dereference").rand, time : (@:checkr _c ?? throw "null pointer dereference").time, certificates : (@:checkr _c ?? throw "null pointer dereference").certificates, nameToCertificate : (@:checkr _c ?? throw "null pointer dereference").nameToCertificate, getCertificate : (@:checkr _c ?? throw "null pointer dereference").getCertificate, getClientCertificate : (@:checkr _c ?? throw "null pointer dereference").getClientCertificate, getConfigForClient : (@:checkr _c ?? throw "null pointer dereference").getConfigForClient, verifyPeerCertificate : (@:checkr _c ?? throw "null pointer dereference").verifyPeerCertificate, verifyConnection : (@:checkr _c ?? throw "null pointer dereference").verifyConnection, rootCAs : (@:checkr _c ?? throw "null pointer dereference").rootCAs, nextProtos : (@:checkr _c ?? throw "null pointer dereference").nextProtos, serverName : (@:checkr _c ?? throw "null pointer dereference").serverName?.__copy__(), clientAuth : (@:checkr _c ?? throw "null pointer dereference").clientAuth, clientCAs : (@:checkr _c ?? throw "null pointer dereference").clientCAs, insecureSkipVerify : (@:checkr _c ?? throw "null pointer dereference").insecureSkipVerify, cipherSuites : (@:checkr _c ?? throw "null pointer dereference").cipherSuites, preferServerCipherSuites : (@:checkr _c ?? throw "null pointer dereference").preferServerCipherSuites, sessionTicketsDisabled : (@:checkr _c ?? throw "null pointer dereference").sessionTicketsDisabled, sessionTicketKey : (@:checkr _c ?? throw "null pointer dereference").sessionTicketKey?.__copy__(), clientSessionCache : (@:checkr _c ?? throw "null pointer dereference").clientSessionCache, unwrapSession : (@:checkr _c ?? throw "null pointer dereference").unwrapSession, wrapSession : (@:checkr _c ?? throw "null pointer dereference").wrapSession, minVersion : (@:checkr _c ?? throw "null pointer dereference").minVersion, maxVersion : (@:checkr _c ?? throw "null pointer dereference").maxVersion, curvePreferences : (@:checkr _c ?? throw "null pointer dereference").curvePreferences, dynamicRecordSizingDisabled : (@:checkr _c ?? throw "null pointer dereference").dynamicRecordSizingDisabled, renegotiation : (@:checkr _c ?? throw "null pointer dereference").renegotiation, keyLogWriter : (@:checkr _c ?? throw "null pointer dereference").keyLogWriter, _sessionTicketKeys : (@:checkr _c ?? throw "null pointer dereference")._sessionTicketKeys, _autoSessionTicketKeys : (@:checkr _c ?? throw "null pointer dereference")._autoSessionTicketKeys } : go._internal.crypto.tls.Tls_config.Config), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig })) : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _ticketKeyFromBytes( _c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _b:go.GoArray<go.GoUInt8>):go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_config.Config> = _c;
        var _key = ({} : go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey);
        var _hashed = go._internal.crypto.sha512.Sha512_sum512.sum512((_b.__slice__(0) : go.Slice<go.GoUInt8>))?.__copy__();
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L815"
        (_key._aesKey.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__((_hashed.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L816"
        (_key._hmacKey.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__((_hashed.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt8>));
        _key._created = _c._time()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L818"
        return _key = _key?.__copy__();
    }
}
