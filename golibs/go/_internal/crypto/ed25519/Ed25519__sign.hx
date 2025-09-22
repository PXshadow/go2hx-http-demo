package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
function _sign(_signature:go.Slice<go.GoUInt8>, _privateKey:go.Slice<go.GoUInt8>, _message:go.Slice<go.GoUInt8>, _domPrefix:go.GoString, _context:go.GoString):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L208"
        {
            var _l = (_privateKey.length : go.GoInt);
            if (_l != ((64 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L209"
                throw new go.AnyInterface((("ed25519: bad private key length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        var __tv0 = (_privateKey.__slice__(0, (32 : go.GoInt)) : go.Slice<go.GoUInt8>), __tv1 = (_privateKey.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt8>);
var _publicKey = __tv1, _seed = __tv0;
        var _h = go._internal.crypto.sha512.Sha512_sum512.sum512(_seed)?.__copy__();
        var __tmp__ = go._internal.crypto.internal.edwards25519.Edwards25519_newscalar.newScalar().setBytesWithClamping((_h.__slice__(0, (32 : go.GoInt)) : go.Slice<go.GoUInt8>)), _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L215"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L216"
            throw new go.AnyInterface(("ed25519: internal error: setting scalar failed" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _prefix = (_h.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _mh = (go._internal.crypto.sha512.Sha512_new_.new_() : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L221"
        if (_domPrefix != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L222"
            _mh.write((_domPrefix : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L223"
            _mh.write((new go.Slice<go.GoUInt8>(1, 1, ...[(_context.length : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L224"
            _mh.write((_context : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L226"
        _mh.write(_prefix);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L227"
        _mh.write(_message);
        var _messageDigest = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (64 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _messageDigest = _mh.sum(_messageDigest);
        var __tmp__ = go._internal.crypto.internal.edwards25519.Edwards25519_newscalar.newScalar().setUniformBytes(_messageDigest), _r:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L231"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L232"
            throw new go.AnyInterface(("ed25519: internal error: setting scalar failed" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var r = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_point.Point() : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_pointdotpoint.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_pointdotPoint })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>).scalarBaseMult(_r);
        var _kh = (go._internal.crypto.sha512.Sha512_new_.new_() : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L238"
        if (_domPrefix != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L239"
            _kh.write((_domPrefix : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L240"
            _kh.write((new go.Slice<go.GoUInt8>(1, 1, ...[(_context.length : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L241"
            _kh.write((_context : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L243"
        _kh.write(r.bytes());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L244"
        _kh.write(_publicKey);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L245"
        _kh.write(_message);
        var _hramDigest = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (64 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _hramDigest = _kh.sum(_hramDigest);
        var __tmp__ = go._internal.crypto.internal.edwards25519.Edwards25519_newscalar.newScalar().setUniformBytes(_hramDigest), _k:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L249"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L250"
            throw new go.AnyInterface(("ed25519: internal error: setting scalar failed" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var s = go._internal.crypto.internal.edwards25519.Edwards25519_newscalar.newScalar().multiplyAdd(_k, _s, _r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L255"
        (_signature.__slice__(0, (32 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(r.bytes());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L256"
        (_signature.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(s.bytes());
    }
