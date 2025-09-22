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
@:keep @:allow(go._internal.crypto.tls.Tls.T_certificateRequestMsg_asInterface) class T_certificateRequestMsg_static_extension {
    @:keep
    @:tdfield
    static public function _unmarshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg>, _data:go.Slice<go.GoUInt8>):Bool {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg> = _m;
        (@:checkr _m ?? throw "null pointer dereference")._raw = _data;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1714"
        if (((_data.length) < (5 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1715"
            return false;
        };
        var _length = ((((_data[(1 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) | ((_data[(2 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_data[(3 : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1719"
        if (((_data.length : go.GoUInt32) - (4u32 : go.GoUInt32) : go.GoUInt32) != (_length)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1720"
            return false;
        };
        var _numCertTypes = (_data[(4 : go.GoInt)] : go.GoInt);
        _data = (_data.__slice__((5 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1725"
        if (((_numCertTypes == (0 : go.GoInt)) || ((_data.length) <= _numCertTypes : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1726"
            return false;
        };
        (@:checkr _m ?? throw "null pointer dereference")._certificateTypes = (new go.Slice<go.GoUInt8>((_numCertTypes : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1730"
        if ((@:checkr _m ?? throw "null pointer dereference")._certificateTypes.__copyTo__(_data) != (_numCertTypes)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1731"
            return false;
        };
        _data = (_data.__slice__(_numCertTypes) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1736"
        if ((@:checkr _m ?? throw "null pointer dereference")._hasSignatureAlgorithm) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1737"
            if (((_data.length) < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1738"
                return false;
            };
            var _sigAndHashLen = (((_data[(0 : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) | (_data[(1 : go.GoInt)] : go.GoUInt16) : go.GoUInt16);
            _data = (_data.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1742"
            if ((_sigAndHashLen & (1 : go.GoUInt16) : go.GoUInt16) != ((0 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1743"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1745"
            if (((_data.length) < (_sigAndHashLen : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1746"
                return false;
            };
            var _numSigAlgos = (_sigAndHashLen / (2 : go.GoUInt16) : go.GoUInt16);
            (@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>((_numSigAlgos : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1750"
            if ((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms != null) for (_i => _ in (@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms) {
                (@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms[(_i : go.GoInt)] = (((_data[(0 : go.GoInt)] : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) << (8i64 : go.GoUInt64) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) | (_data[(1 : go.GoInt)] : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme);
                _data = (_data.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1756"
        if (((_data.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1757"
            return false;
        };
        var _casLength = (((_data[(0 : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) | (_data[(1 : go.GoInt)] : go.GoUInt16) : go.GoUInt16);
        _data = (_data.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1761"
        if (((_data.length) < (_casLength : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1762"
            return false;
        };
        var _cas = (new go.Slice<go.GoUInt8>((_casLength : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1765"
        _cas.__copyTo__(_data);
        _data = (_data.__slice__(_casLength) : go.Slice<go.GoUInt8>);
        (@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities = (null : go.Slice<go.Slice<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1769"
        while (((_cas.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1770"
            if (((_cas.length) < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1771"
                return false;
            };
            var _caLen = (((_cas[(0 : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) | (_cas[(1 : go.GoInt)] : go.GoUInt16) : go.GoUInt16);
            _cas = (_cas.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1776"
            if (((_cas.length) < (_caLen : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1777"
                return false;
            };
            (@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities = ((@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities.__append__((_cas.__slice__(0, _caLen) : go.Slice<go.GoUInt8>)) : go.Slice<go.Slice<go.GoUInt8>>);
            _cas = (_cas.__slice__(_caLen) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1784"
        return (_data.length) == ((0 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function _marshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1657"
        if ((@:checkr _m ?? throw "null pointer dereference")._raw != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1658"
            return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
        };
        var _length = (((1 : go.GoInt) + ((@:checkr _m ?? throw "null pointer dereference")._certificateTypes.length) : go.GoInt) + (2 : go.GoInt) : go.GoInt);
        var _casLength = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1664"
        if ((@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities != null) for (__3 => _ca in (@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities) {
            _casLength = (_casLength + (((2 : go.GoInt) + (_ca.length) : go.GoInt)) : go.GoInt);
        };
        _length = (_length + (_casLength) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1669"
        if ((@:checkr _m ?? throw "null pointer dereference")._hasSignatureAlgorithm) {
            _length = (_length + (((2 : go.GoInt) + ((2 : go.GoInt) * ((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms.length) : go.GoInt) : go.GoInt)) : go.GoInt);
        };
        var _x = (new go.Slice<go.GoUInt8>(((4 : go.GoInt) + _length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _x[(0 : go.GoInt)] = (13 : go.GoUInt8);
        _x[(1 : go.GoInt)] = ((_length >> (16i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(2 : go.GoInt)] = ((_length >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(3 : go.GoInt)] = (_length : go.GoUInt8);
        _x[(4 : go.GoInt)] = ((@:checkr _m ?? throw "null pointer dereference")._certificateTypes.length : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1681"
        (_x.__slice__((5 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((@:checkr _m ?? throw "null pointer dereference")._certificateTypes);
        var _y = (_x.__slice__(((5 : go.GoInt) + ((@:checkr _m ?? throw "null pointer dereference")._certificateTypes.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1684"
        if ((@:checkr _m ?? throw "null pointer dereference")._hasSignatureAlgorithm) {
            var _n = (((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms.length) * (2 : go.GoInt) : go.GoInt);
            _y[(0 : go.GoInt)] = ((_n >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
            _y[(1 : go.GoInt)] = (_n : go.GoUInt8);
            _y = (_y.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1689"
            if ((@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms != null) for (__4 => _sigAlgo in (@:checkr _m ?? throw "null pointer dereference")._supportedSignatureAlgorithms) {
                _y[(0 : go.GoInt)] = ((_sigAlgo >> (8i64 : go.GoUInt64) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) : go.GoUInt8);
                _y[(1 : go.GoInt)] = (_sigAlgo : go.GoUInt8);
                _y = (_y.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
        };
        _y[(0 : go.GoInt)] = ((_casLength >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _y[(1 : go.GoInt)] = (_casLength : go.GoUInt8);
        _y = (_y.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1699"
        if ((@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities != null) for (__4 => _ca in (@:checkr _m ?? throw "null pointer dereference")._certificateAuthorities) {
            _y[(0 : go.GoInt)] = (((_ca.length) >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
            _y[(1 : go.GoInt)] = (_ca.length : go.GoUInt8);
            _y = (_y.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1703"
            _y.__copyTo__(_ca);
            _y = (_y.__slice__((_ca.length)) : go.Slice<go.GoUInt8>);
        };
        (@:checkr _m ?? throw "null pointer dereference")._raw = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1708"
        return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
    }
}
