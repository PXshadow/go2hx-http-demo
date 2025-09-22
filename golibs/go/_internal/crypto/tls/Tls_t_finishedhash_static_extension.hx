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
@:keep @:allow(go._internal.crypto.tls.Tls.T_finishedHash_asInterface) class T_finishedHash_static_extension {
    @:keep
    @:tdfield
    static public function _discardHandshakeBuffer( _h:go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>):Void {
        @:recv var _h:go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash> = _h;
        (@:checkr _h ?? throw "null pointer dereference")._buffer = (null : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _hashForClientCertificate( _h:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash, _sigType:go.GoUInt8, _hashAlg:go._internal.crypto.Crypto_hash.Hash):go.Slice<go.GoUInt8> {
        @:recv var _h:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash = _h?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L228"
        if (((((_h._version >= (771 : go.GoUInt16) : Bool) || (_sigType == (228 : go.GoUInt8)) : Bool)) && (_h._buffer == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L229"
            throw new go.AnyInterface(("tls: handshake hash for a client certificate requested after discarding the handshake buffer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L232"
        if (_sigType == ((228 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L233"
            return _h._buffer;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L236"
        if ((_h._version >= (771 : go.GoUInt16) : Bool)) {
            var _hash = (_hashAlg.new_() : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L238"
            _hash.write(_h._buffer);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L239"
            return _hash.sum((null : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L242"
        if (_sigType == ((227 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L243"
            return _h._server.sum((null : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L246"
        return _h.sum();
    }
    @:keep
    @:tdfield
    static public function _serverSum( _h:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash, _masterSecret:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _h:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash = _h?.__copy__();
        var _out = (new go.Slice<go.GoUInt8>((12 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L221"
        _h._prf(_out, _masterSecret, go._internal.crypto.tls.Tls__serverfinishedlabel._serverFinishedLabel, _h.sum());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L222"
        return _out;
    }
    @:keep
    @:tdfield
    static public function _clientSum( _h:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash, _masterSecret:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _h:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash = _h?.__copy__();
        var _out = (new go.Slice<go.GoUInt8>((12 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L213"
        _h._prf(_out, _masterSecret, go._internal.crypto.tls.Tls__clientfinishedlabel._clientFinishedLabel, _h.sum());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L214"
        return _out;
    }
    @:keep
    @:tdfield
    static public function sum( _h:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash):go.Slice<go.GoUInt8> {
        @:recv var _h:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash = _h?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L200"
        if ((_h._version >= (771 : go.GoUInt16) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L201"
            return _h._client.sum((null : go.Slice<go.GoUInt8>));
        };
        var _out = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (36 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _out = _h._clientMD5.sum(_out);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L206"
        return _h._client.sum(_out);
    }
    @:keep
    @:tdfield
    static public function write( _h:go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>, _msg:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _h:go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash> = _h;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L184"
        (@:checkr _h ?? throw "null pointer dereference")._client.write(_msg);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L185"
        (@:checkr _h ?? throw "null pointer dereference")._server.write(_msg);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L187"
        if (((@:checkr _h ?? throw "null pointer dereference")._version < (771 : go.GoUInt16) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L188"
            (@:checkr _h ?? throw "null pointer dereference")._clientMD5.write(_msg);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L189"
            (@:checkr _h ?? throw "null pointer dereference")._serverMD5.write(_msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L192"
        if ((@:checkr _h ?? throw "null pointer dereference")._buffer != null) {
            (@:checkr _h ?? throw "null pointer dereference")._buffer = ((@:checkr _h ?? throw "null pointer dereference")._buffer.__append__(...(_msg : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L196"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_msg.length), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
