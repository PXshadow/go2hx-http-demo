package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
function _verify(_publicKey:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey, _message:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>, _domPrefix:go.GoString, _context:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L305"
        {
            var _l = (_publicKey.length : go.GoInt);
            if (_l != ((32 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L306"
                throw new go.AnyInterface((("ed25519: bad public key length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L309"
        if (((_sig.length != (64 : go.GoInt)) || ((_sig[(63 : go.GoInt)] & (224 : go.GoUInt8) : go.GoUInt8) != (0 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L310"
            return false;
        };
        var __tmp__ = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_point.Point() : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_pointdotpoint.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_pointdotPoint })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>).setBytes(_publicKey), a:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L314"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L315"
            return false;
        };
        var _kh = (go._internal.crypto.sha512.Sha512_new_.new_() : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L319"
        if (_domPrefix != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L320"
            _kh.write((_domPrefix : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L321"
            _kh.write((new go.Slice<go.GoUInt8>(1, 1, ...[(_context.length : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L322"
            _kh.write((_context : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L324"
        _kh.write((_sig.__slice__(0, (32 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L325"
        _kh.write(_publicKey);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L326"
        _kh.write(_message);
        var _hramDigest = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (64 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _hramDigest = _kh.sum(_hramDigest);
        var __tmp__ = go._internal.crypto.internal.edwards25519.Edwards25519_newscalar.newScalar().setUniformBytes(_hramDigest), _k:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L330"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L331"
            throw new go.AnyInterface(("ed25519: internal error: setting scalar failed" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var __tmp__ = go._internal.crypto.internal.edwards25519.Edwards25519_newscalar.newScalar().setCanonicalBytes((_sig.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt8>)), s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L335"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L336"
            return false;
        };
        var _minusA = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_point.Point() : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_pointdotpoint.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_pointdotPoint })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>).negate(a);
        var r = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_point.Point() : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_pointdotpoint.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_pointdotPoint })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>).varTimeDoubleScalarBaseMult(_k, _minusA, s);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L343"
        return go._internal.bytes.Bytes_equal.equal((_sig.__slice__(0, (32 : go.GoInt)) : go.Slice<go.GoUInt8>), r.bytes());
    }
