package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
function _newKeyFromSeed(_privateKey:go.Slice<go.GoUInt8>, _seed:go.Slice<go.GoUInt8>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L167"
        {
            var _l = (_seed.length : go.GoInt);
            if (_l != ((32 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L168"
                throw new go.AnyInterface((("ed25519: bad seed length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        var _h = go._internal.crypto.sha512.Sha512_sum512.sum512(_seed)?.__copy__();
        var __tmp__ = go._internal.crypto.internal.edwards25519.Edwards25519_newscalar.newScalar().setBytesWithClamping((_h.__slice__(0, (32 : go.GoInt)) : go.Slice<go.GoUInt8>)), _s:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L173"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L174"
            throw new go.AnyInterface(("ed25519: internal error: setting scalar failed" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var a = (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_point.Point() : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_pointdotpoint.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_pointdotPoint })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>).scalarBaseMult(_s);
        var _publicKey = a.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L180"
        _privateKey.__copyTo__(_seed);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L181"
        (_privateKey.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_publicKey);
    }
