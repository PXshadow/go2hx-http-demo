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
function _extractPadding(_payload:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.GoUInt8; } {
        var _toRemove = (0 : go.GoInt), _good = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L280"
        if (((_payload.length) < (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L281"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoUInt8; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoUInt8) };
                _toRemove = __tmp__._0;
                _good = __tmp__._1;
                __tmp__;
            };
        };
        var _paddingLen = (_payload[((_payload.length) - (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
        var _t = ((((_payload.length) - (1 : go.GoInt) : go.GoInt) : go.GoUInt) - (_paddingLen : go.GoUInt) : go.GoUInt);
        _good = (((-1 ^ _t : go.GoInt32) >> (31i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8);
        var _toCheck = (256 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L292"
        if ((_toCheck > (_payload.length) : Bool)) {
            _toCheck = (_payload.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L296"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _toCheck : Bool)) {
                var _t = ((_paddingLen : go.GoUInt) - (_i : go.GoUInt) : go.GoUInt);
var _mask = (((-1 ^ _t : go.GoInt32) >> (31i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8);
var _b = (_payload[(((_payload.length) - (1 : go.GoInt) : go.GoInt) - _i : go.GoInt)] : go.GoUInt8);
_good = (_good & (((((_mask & _paddingLen : go.GoUInt8) ^ (_mask & _b : go.GoUInt8) : go.GoUInt8)) ^ (-1i64 : go.GoInt32) : go.GoUInt8)) : go.GoUInt8);
                _i++;
            };
        };
        _good = (_good & ((_good << (4i64 : go.GoUInt64) : go.GoUInt8)) : go.GoUInt8);
        _good = (_good & ((_good << (2i64 : go.GoUInt64) : go.GoUInt8)) : go.GoUInt8);
        _good = (_good & ((_good << (1i64 : go.GoUInt64) : go.GoUInt8)) : go.GoUInt8);
        _good = (((_good : go.GoInt8) >> (7i64 : go.GoUInt64) : go.GoInt8) : go.GoUInt8);
        _paddingLen = (_paddingLen & (_good) : go.GoUInt8);
        _toRemove = ((_paddingLen : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L323"
        return { _0 : _toRemove, _1 : _good };
    }
